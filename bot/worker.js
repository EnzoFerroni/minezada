// Bot do Discord para ligar e desligar o servidor. Roda em um Cloudflare Worker (gratis).
// Segredos (wrangler secret put): PUBLIC_KEY, BOT_TOKEN, APPLICATION_ID, DONO, AMIGOS, CANAL,
// TUYA_ID, TUYA_SECRET, TUYA_DEVICE, HOST_TOKEN. Estado no KV "BOT".
// Os hosts perguntam em /host a cada 30 s; o Worker nunca fala com o PC direto.

const TUYA = 'https://openapi.tuyaus.com'
const WATTS_PC_LIGADO = 20       // abaixo disso o PC esta desligado (a tomada fica em ~0-3 W)
// Com 5 s a fonte ainda tinha carga e a placa-mae nao percebia a queda. Maximo uns 20 s: o Worker morre 30 s depois de responder.
const CORTE = 15000              // ms com a tomada desligada antes de religar
const RELER = 5000               // ms ate a segunda leitura quando o PC deu sinal ha pouco e esta sem consumo
const CONFIRMA = 30000           // ms entre as duas leituras antes de desligar a tomada
const PC_BUSCA = 180             // o PC busca o pedido uns 60 s depois de ligar; sem buscar em 3 min, corta a tomada de novo
const ESPERA_USO = 120           // segundos entre dois /ligar ou /desligar da mesma pessoa
const PEDIDO_VALE = 900          // pedido some depois de 15 min sem host buscar
const MAC_BUSCA = 120           // o Mac busca pedidos a cada 30 s; sem buscar em 2 min, vai para o PC
const DONO_RESPONDE = 120       // dono usando o Mac: tempo para ele mandar para o PC antes de abrir no Mac
const ABRE_EM = 600              // servidor ainda fechado 10 min depois do pedido ao PC: tenta de novo
const PROGRESSO_VALE = 1800      // mensagem de abertura com mais de 30 min: o host sumiu
const HOST_VALE = 600            // sem noticia do host em 10 min: considera fechado
const SERVIDOR = 'https://mc.minezada.dpdns.org' // rota do tunel: responde 101 so com o servidor aberto
const enc = new TextEncoder()

const hex = (b) => [...new Uint8Array(b)].map((x) => x.toString(16).padStart(2, '0')).join('')
const deHex = (s) => new Uint8Array(s.match(/../g).map((h) => parseInt(h, 16)))
const json = (o, status = 200) => new Response(JSON.stringify(o), { status, headers: { 'content-type': 'application/json' } })
const msg = (content, privada = false) => json({ type: 4, data: { content, flags: privada ? 64 : 4096, allowed_mentions: { parse: [] } } })
const dormir = (ms) => new Promise((r) => setTimeout(r, ms))

async function assinaturaOk(req, corpo, env) {
  const sig = req.headers.get('x-signature-ed25519'), ts = req.headers.get('x-signature-timestamp')
  if (!sig || !ts || !/^[0-9a-f]{128}$/i.test(sig)) return false
  const chave = await crypto.subtle.importKey('raw', deHex(env.PUBLIC_KEY), { name: 'Ed25519' }, false, ['verify'])
  return crypto.subtle.verify('Ed25519', chave, deHex(sig), enc.encode(ts + corpo))
}

async function iguais(a, b) {
  const [x, y] = [enc.encode(a), enc.encode(b)]
  return x.length === y.length && crypto.subtle.timingSafeEqual(x, y)
}

// API da Tuya: assinatura HMAC-SHA256 de client_id + token + t + metodo/hash do corpo/caminho.
async function tuya(env, metodo, caminho, corpo = '', token = '') {
  const t = String(Date.now())
  const hash = hex(await crypto.subtle.digest('SHA-256', enc.encode(corpo)))
  const texto = `${env.TUYA_ID}${token}${t}${metodo}\n${hash}\n\n${caminho}`
  const k = await crypto.subtle.importKey('raw', enc.encode(env.TUYA_SECRET), { name: 'HMAC', hash: 'SHA-256' }, false, ['sign'])
  const sign = hex(await crypto.subtle.sign('HMAC', k, enc.encode(texto))).toUpperCase()
  const h = { client_id: env.TUYA_ID, sign, t, sign_method: 'HMAC-SHA256', 'content-type': 'application/json' }
  if (token) h.access_token = token
  const r = await (await fetch(TUYA + caminho, { method: metodo, headers: h, body: corpo || undefined })).json()
  if (!r.success) throw new Error(`Tuya ${r.code}: ${r.msg}`)
  return r.result
}
async function tomada(env) {
  const token = (await tuya(env, 'GET', '/v1.0/token?grant_type=1')).access_token
  const caminho = `/v1.0/iot-03/devices/${env.TUYA_DEVICE}`
  const est = Object.fromEntries((await tuya(env, 'GET', `${caminho}/status`, '', token)).map((s) => [s.code, s.value]))
  return {
    ligada: est.switch_1 === true,
    watts: (est.cur_power ?? 0) / 10,
    mudar: (v) => tuya(env, 'POST', `${caminho}/commands`, JSON.stringify({ commands: [{ code: 'switch_1', value: v }] }), token),
  }
}

// A BIOS liga o PC quando a energia volta: tomada ja ligada precisa de um corte antes.
async function religar(t) {
  if (t.ligada) { await t.mudar(false); await dormir(CORTE) }
  await t.mudar(true)
}

// Lista de quem pode usar: fica no KV (muda por /adicionar e /remover). Na primeira vez vem do segredo AMIGOS.
async function listaAmigos(env) {
  const l = await env.BOT.get('amigos', 'json')
  return l ?? (env.AMIGOS ?? '').split(',').map((s) => s.trim()).filter(Boolean)
}

async function hosts(env) {
  const r = {}
  for (const n of ['pc', 'mac']) {
    const h = await env.BOT.get(`host:${n}`, 'json')
    if (h && Date.now() - h.t < HOST_VALE * 1000) r[n] = h
  }
  return r
}
// Conferencia sem depender do bot do host: o tunel so aceita o WebSocket com o servidor aberto.
async function abertoPeloTunel(limite = 8000) {
  const r = await fetch(SERVIDOR, { headers: { upgrade: 'websocket' }, signal: AbortSignal.timeout(limite) }).catch(() => null)
  if (r?.webSocket) { r.webSocket.accept(); r.webSocket.close() }
  return r?.status === 101
}
const pedir = (env, host, acao, quem) => env.BOT.put(`pedido:${host}`, JSON.stringify({ acao, quem, t: Date.now() }), { expirationTtl: PEDIDO_VALE })

async function discord(env, caminho, metodo, corpo) {
  const r = await fetch(`https://discord.com/api/v10${caminho}`, {
    method: metodo, body: JSON.stringify(corpo),
    // Sem User-Agent no formato do Discord a API recusa com 40333.
    headers: { authorization: `Bot ${env.BOT_TOKEN}`, 'content-type': 'application/json', 'user-agent': 'DiscordBot (https://github.com/EnzoFerroni/minezada, 1.0)' },
  })
  if (!r.ok) throw new Error(`Discord ${r.status}: ${await r.text()}`)
  return r.json()
}
// Canal: curto e sem notificar ninguem. Detalhe (qual computador, quem pediu, erro) vai so no privado do dono.
const SILENCIOSA = 4096
const ABRINDO = 'Servidor abrindo, uns 5 minutos.'
const noCanal = (env, content) =>
  discord(env, `/channels/${env.CANAL}/messages`, 'POST', { content, flags: SILENCIOSA, allowed_mentions: { parse: [] } })
// Quanto falta para abrir: uma mensagem so, editada a cada noticia do host (editar nao notifica). KV "abrindo" = { id, t }.
const ETAPAS = {
  preparar: () => 'Conferindo se tem mod novo para baixar.',
  drive: () => 'Esperando o Google Drive sincronizar. Ele estava fechado, entao leva 1 minuto e meio a mais.',
  entrega: () => 'Esperando o outro computador salvar e entregar o mundo.',
  baixar: (p) => `Baixando o mundo${p.total ? `: ${tamanho(p.feito)} de ${tamanho(p.total)}` : ''}. Demora mais quando muita coisa mudou desde a ultima vez neste computador.`,
  montar: () => 'Mundo baixado. Conferindo se esta inteiro.',
  tuneis: () => 'Ligando a conexao para voces entrarem.',
  mods: () => 'Carregando os mods. E a ultima etapa.',
  pronto: () => 'Servidor aberto.',
  erro: () => 'O servidor nao abriu. Ja avisei o dono.',
}
const tamanho = (mb) => mb < 1024 ? `${mb} MB` : `${(mb / 1024).toFixed(1).replace('.', ',')} GB`
function lerProgresso(q) {
  const etapa = q.get('etapa') ?? ''
  if (!Object.hasOwn(ETAPAS, etapa)) return null
  const n = (k, max) => Math.min(max, /^\d{1,9}$/.test(q.get(k) ?? '') ? Number(q.get(k)) : 0)
  return { etapa, pct: n('pct', 100), feito: n('feito', 1e6), total: n('total', 1e6), falta: n('falta', 86400) }
}
function textoProgresso(p) {
  const texto = ETAPAS[p.etapa](p)
  if (p.etapa === 'erro' || p.etapa === 'pronto') return texto
  const cheio = Math.round(p.pct / 5)
  const falta = !p.falta ? '' : p.falta < 60 ? ' Falta menos de 1 minuto.' : ` Faltam uns ${Math.ceil(p.falta / 60)} minutos.`
  return `Servidor abrindo: ${p.pct}%\n\`${'█'.repeat(cheio)}${'░'.repeat(20 - cheio)}\`\n${texto}${falta}`
}
async function guardarAbrindo(env, content) {
  const { id } = await noCanal(env, content)
  if (id) await env.BOT.put('abrindo', JSON.stringify({ id, t: Date.now() }), { expirationTtl: 7200 })
}
async function mostrarProgresso(env, p) {
  const id = (await env.BOT.get('abrindo', 'json'))?.id
  const acabou = p.etapa === 'pronto' || p.etapa === 'erro'
  // Aberto pela janela, sem /ligar: a primeira noticia cria a mensagem.
  if (!id) return acabou ? undefined : guardarAbrindo(env, textoProgresso(p))
  if (acabou) await env.BOT.delete('abrindo')
  await discord(env, `/channels/${env.CANAL}/messages/${id}`, 'PATCH', { content: textoProgresso(p), allowed_mentions: { parse: [] } })
  if (p.etapa === 'erro') await avisarDono(env, 'O servidor nao abriu. O motivo esta na janela do iniciar (Mac) ou em server/logs/bot.log e iniciar.log (PC).')
}
// Host que sumiu no meio (desligou, sem internet): encerra a mensagem, para a barra nao ficar parada.
async function conferirProgresso(env) {
  const a = await env.BOT.get('abrindo', 'json')
  if (!a || Date.now() - a.t < PROGRESSO_VALE * 1000) return
  const aberto = Object.values(await hosts(env)).some((h) => h.rodando) || await abertoPeloTunel()
  await mostrarProgresso(env, { etapa: aberto ? 'pronto' : 'erro' })
}
async function noPrivado(env, corpo) {
  const { id } = await discord(env, '/users/@me/channels', 'POST', { recipient_id: env.DONO })
  await discord(env, `/channels/${id}/messages`, 'POST', { allowed_mentions: { parse: [] }, ...corpo })
}
// Nome e mencao: no privado, o Discord mostra a mencao de quem nao esta no cache do aparelho como "usuario-desconhecido".
// Sem resposta da API, fica a mencao.
const nomeDe = async (env, id) => {
  const u = await discord(env, `/users/${id}`, 'GET').catch(() => null)
  const n = (u?.global_name || u?.username || '').replace(/[\\`*_~|<>@\[\]()#:]/g, '').trim()
  return n ? `**${n}** (<@${id}>)` : `<@${id}>`
}
// Aviso ao dono. Falha (privado fechado) nao atrapalha o comando.
const avisarDono = (env, content) => noPrivado(env, { content }).catch((e) => console.log(`privado: ${e.message}`))
const responderDepois = (env, i, content) =>
  discord(env, `/webhooks/${env.APPLICATION_ID}/${i.token}/messages/@original`, 'PATCH', { content, allowed_mentions: { parse: [] } })

// /ligar demora (Tuya + espera do rele): responde "pensando" so para quem pediu e termina em segundo plano.
async function ligar(env, i, quem) {
  try {
    if (Object.values(await hosts(env)).some((h) => h.rodando) || await abertoPeloTunel()) return await responderDepois(env, i, 'O servidor ja esta aberto.')
    if (await env.BOT.get('abrir:pc')) return await responderDepois(env, i, 'O servidor ja esta abrindo. O canal avisa quando der para entrar.')
    // Mac em casa vem sempre primeiro. Com o dono usando, o pedido espera 2 min para ele poder mandar para o PC.
    const casa = (await hosts(env)).mac?.casa ?? 0
    if (casa === 1) {
      await env.BOT.put('pedido:mac', JSON.stringify({ acao: 'ligar', quem, t: Date.now() + DONO_RESPONDE * 1000 }), { expirationTtl: PEDIDO_VALE })
      await noPrivado(env, {
        content: `${await nomeDe(env, quem)} quer abrir o servidor e voce esta usando o Mac. Sem resposta em 2 minutos, abre no Mac.`,
        components: [{ type: 1, components: [
          { type: 2, style: 3, label: 'Abrir no Mac agora', custom_id: `agora:${quem}` },
          { type: 2, style: 1, label: 'Mandar para o PC', custom_id: `mandar:${quem}` },
        ] }],
      }).catch((e) => console.log(`privado: ${e.message}`))
    } else if (casa === 2) {
      await pedir(env, 'mac', 'ligar', quem)
      await avisarDono(env, `${await nomeDe(env, quem)} abriu o servidor no Mac. Se ele nao responder em 2 minutos, vai para o PC.`)
    } else if (!await ligarPc(env, quem)) {
      return await responderDepois(env, i, 'O computador do servidor esta em uso. Se o dono nao recusar, abre em 2 minutos. O canal avisa.')
    }
    await responderDepois(env, i, 'Pedido feito.')
    await guardarAbrindo(env, ABRINDO)
  } catch (e) {
    await avisarDono(env, `/ligar de ${await nomeDe(env, quem)} deu erro: ${e.message}`)
    await responderDepois(env, i, 'Nao consegui abrir o servidor. Ja avisei o dono.').catch(() => {})
  }
}

// Abre no PC: religa a tomada se ele esta desligado (true). Ligado e em uso, avisa o dono e abre em 2 min se ele nao recusar (false).
// Quem decide e o consumo: o ultimo sinal do PC ainda vale por 10 min depois de ele desligar.
// KV "abrir:pc" = pedido que ainda nao virou servidor aberto (conferirAbertura).
async function ligarPc(env, quem, escolhido = false, vez = 0) {
  await env.BOT.put('abrir:pc', JSON.stringify({ quem, vez, t: Date.now() }), { expirationTtl: 3600 })
  const comConsumo = (t) => t.ligada && t.watts >= WATTS_PC_LIGADO
  let t = await tomada(env).catch(() => tomada(env))
  // Sinal recente e sem consumo: le de novo antes de cortar a energia.
  if (!comConsumo(t) && (await hosts(env)).pc) { await dormir(RELER); t = await tomada(env) }
  if (comConsumo(t)) {
    if (escolhido) {
      await pedir(env, 'pc', 'ligar', quem)
      await avisarDono(env, 'Abrindo no PC, que ja estava ligado.')
      return true
    }
    // "espera": a tomada ainda nao foi mexida. Se o PC desligar nesse meio tempo, o insistirPc liga.
    await env.BOT.put('pedido:pc', JSON.stringify({ acao: 'ligar', quem, t: Date.now() + DONO_RESPONDE * 1000, espera: true }), { expirationTtl: PEDIDO_VALE })
    await noPrivado(env, {
      content: `${await nomeDe(env, quem)} quer abrir o servidor e o PC esta ligado. Sem resposta em 2 minutos, abre no PC.`,
      components: [{ type: 1, components: [
        { type: 2, style: 3, label: 'Abrir no PC agora', custom_id: `abrir:pc:${quem}` },
        { type: 2, style: 1, label: 'Abrir no Mac', custom_id: `abrir:mac:${quem}` },
        { type: 2, style: 4, label: 'Recusar', custom_id: `recusar:${quem}` },
      ] }],
    }).catch((e) => console.log(`privado: ${e.message}`))
    return false
  }
  await pedir(env, 'pc', 'ligar', quem)
  await religar(t)
  await avisarDono(env, `Liguei o PC para abrir o servidor (pedido de ${await nomeDe(env, quem)}).`)
  return true
}
async function esquecerPc(env) {
  await env.BOT.delete('abrir:pc')
  if ((await env.BOT.get('pedido:pc', 'json'))?.acao === 'ligar') await env.BOT.delete('pedido:pc')
}

// Pedido buscado ou vencido e servidor fechado depois de 10 min (o PC desligou no meio, o iniciar falhou): tenta mais uma vez
// e, se nao der, avisa. Sem isto o pedido some calado.
async function conferirAbertura(env) {
  const a = await env.BOT.get('abrir:pc', 'json')
  if (!a || Date.now() - a.t < ABRE_EM * 1000 || await env.BOT.get('pedido:pc')) return
  if (Object.values(await hosts(env)).some((h) => h.rodando) || await abertoPeloTunel()) return env.BOT.delete('abrir:pc')
  if (a.vez === 0) return ligarPc(env, a.quem, true, 1)
  await env.BOT.delete('abrir:pc')
  await noCanal(env, 'Nao consegui abrir o servidor. Ja avisei o dono.')
  await avisarDono(env, `Tentei abrir no PC duas vezes e o servidor nao abriu (pedido de ${await nomeDe(env, a.quem)}). Veja a janela do servidor ou o iniciar.log no PC.`)
}

// O Mac pode ter saido de casa ou dormido depois do ultimo sinal: pedido que ele nao buscou vai para o PC.
async function passarParaPc(env) {
  const p = await env.BOT.get('pedido:mac', 'json')
  if (p?.acao !== 'ligar' || Date.now() - p.t < MAC_BUSCA * 1000) return
  await env.BOT.delete('pedido:mac')
  if (Object.values(await hosts(env)).some((h) => h.rodando) || await abertoPeloTunel()) return
  await avisarDono(env, 'O Mac nao respondeu. Vou tentar o PC.')
  await ligarPc(env, p.quem).catch((e) => avisarDono(env, `Deu erro no PC: ${e.message}`))
}

// O PC nao buscou o pedido e continua sem consumo: nao ligou. Repete o corte a cada 5 min ate o pedido vencer.
async function insistirPc(env) {
  const p = await env.BOT.get('pedido:pc', 'json')
  if (p?.acao !== 'ligar' || (!p.espera && Date.now() - p.t < PC_BUSCA * 1000)) return
  const t = await tomada(env)
  if (t.ligada && t.watts >= WATTS_PC_LIGADO) return
  // Pedido que esperava o dono: o PC desligou depois da pergunta, entao esta e a primeira tentativa.
  if (p.espera) await pedir(env, 'pc', 'ligar', p.quem)
  await religar(t)
  await avisarDono(env, p.espera ? `Liguei o PC para abrir o servidor (pedido de ${await nomeDe(env, p.quem)}).` : 'O PC ainda nao ligou. Tentei de novo pela tomada.')
}

// PC desligado: desliga a tomada tambem, e o proximo /ligar so precisa religar. So olha entre 10 min e 1 h depois do ultimo
// sinal (o host:pc some do KV em 1 h), para gastar pouco da cota da Tuya.
async function desligarTomada(env) {
  const livre = async () => {
    const h = await env.BOT.get('host:pc', 'json')
    return h && Date.now() - h.t >= HOST_VALE * 1000 && !(await env.BOT.get('pedido:pc'))
  }
  const parado = (t) => t.ligada && t.watts < WATTS_PC_LIGADO
  if (!(await livre()) || !parado(await tomada(env))) return
  // Alguem pode ter acabado de ligar: o consumo leva uns 10 s para aparecer.
  await dormir(CONFIRMA)
  const t = await tomada(env)
  if (parado(t) && await livre()) await t.mudar(false)
}

async function comando(env, i, ctx) {
  const quem = i.member?.user?.id ?? i.user?.id
  const dono = quem === env.DONO
  const amigos = await listaAmigos(env)
  const pode = dono || amigos.includes(quem)
  if (!pode) return msg('Voce nao esta na lista do bot.', true)
  if (i.channel_id !== env.CANAL) return msg(`Use o bot so no canal <#${env.CANAL}>.`, true)
  const nome = i.data.name

  if (nome === 'bloquear' || nome === 'liberar') {
    if (!dono) return msg('So o dono usa este comando.', true)
    if (nome === 'bloquear') { await env.BOT.put('bloqueado', '1'); await esquecerPc(env) } else await env.BOT.delete('bloqueado')
    return msg(nome === 'bloquear' ? 'Bloqueado: ninguem abre o servidor pelo bot.' : 'Liberado.')
  }
  if (nome === 'adicionar' || nome === 'remover') {
    if (!dono) return msg('So o dono usa este comando.', true)
    const alvo = i.data.options?.find((o) => o.name === 'pessoa')?.value
    if (!alvo || !/^\d{15,21}$/.test(alvo)) return msg('Escolha uma pessoa.', true)
    if (alvo === env.DONO) return msg('O dono ja pode tudo.', true)
    const nova = nome === 'adicionar' ? [...new Set([...amigos, alvo])] : amigos.filter((id) => id !== alvo)
    await env.BOT.put('amigos', JSON.stringify(nova))
    return msg(nome === 'adicionar' ? `<@${alvo}> agora pode usar o bot.` : `<@${alvo}> saiu da lista do bot.`)
  }
  if (nome === 'computadores') return msg(dono ? await resumoComputadores(env) : 'So o dono usa este comando.', true)
  if (nome === 'permissoes') {
    const nomes = amigos.map((id) => `<@${id}>`).join(', ')
    return msg([
      `Dono: <@${env.DONO}> (todos os comandos, /bloquear, /liberar, fecha com gente depois de confirmar).`,
      `Lista: ${nomes || 'ninguem'} (/ligar, /desligar so com o servidor vazio, /estado; 2 min entre comandos).`,
      'O dono muda a lista com /adicionar e /remover.',
    ].join('\n'), true)
  }
  if (nome === 'estado') {
    const h = await hosts(env)
    const abertos = Object.keys(h).filter((n) => h[n].rodando)
    const fora = !abertos.length && await abertoPeloTunel()
    const t = await tomada(env).catch(() => null)
    const pc = !t ? 'nao consegui ler a tomada' : t.ligada && t.watts >= WATTS_PC_LIGADO ? 'ligado' : 'desligado'
    const bloq = (await env.BOT.get('bloqueado')) ? 'sim' : 'nao'
    const gente = abertos.length && h[abertos[0]].jogadores >= 0 ? `, ${h[abertos[0]].jogadores} jogando` : ''
    return msg(`Servidor: ${abertos.length ? 'aberto (' + abertos.join(', ') + gente + ')' : fora ? 'aberto (sem noticia do bot do host)' : 'fechado'}. PC: ${pc}. Bloqueado: ${bloq}.`, true)
  }

  if (!dono) {
    const chave = `uso:${quem}`
    if (await env.BOT.get(chave)) return msg('Espere 2 minutos entre um comando e outro.', true)
    await env.BOT.put(chave, '1', { expirationTtl: ESPERA_USO })
  }
  if (nome === 'ligar') {
    if (await env.BOT.get('bloqueado')) return msg('O dono bloqueou o servidor por agora.', true)
    ctx.waitUntil(ligar(env, i, quem))
    return json({ type: 5, data: { flags: 64 } })
  }
  if (nome === 'desligar') {
    const h = await hosts(env)
    const alvo = Object.keys(h).find((n) => h[n].rodando)
    if (!alvo) return msg('O servidor nao esta aberto.', true)
    const n = h[alvo].jogadores ?? -1
    if (!dono && n !== 0) return msg(n > 0 ? `Tem ${n} jogando agora. So fecha com o servidor vazio (ou pelo dono).` : 'Nao sei quantos estao jogando agora. Tente de novo em 2 minutos.', true)
    // Dono com gente jogando: confirma antes, por botao que so ele ve.
    if (n !== 0) return json({ type: 4, data: { flags: 64, content: n > 0 ? `Tem ${n} jogando. Fechar mesmo assim?` : 'Nao sei quantos estao jogando. Fechar mesmo assim?',
      components: [{ type: 1, components: [{ type: 2, style: 4, label: 'Fechar mesmo assim', custom_id: `forcar:${alvo}` }] }] } })
    await pedir(env, alvo, 'desligar', quem)
    if (!dono) ctx.waitUntil(avisarDono(env, `${await nomeDe(env, quem)} pediu para fechar o servidor (${alvo}).`))
    return msg('Servidor fechando em ate 1 minuto.')
  }
  return msg('Comando desconhecido.', true)
}

async function botao(env, i, ctx) {
  const quem = i.member?.user?.id ?? i.user?.id
  if (quem !== env.DONO) return msg('So o dono responde isto.', true)
  const partes = i.data.custom_id.split(':')
  if (partes[0] === 'forcar') {
    if (partes[1] !== 'pc' && partes[1] !== 'mac') return msg('Botao invalido.', true)
    await pedir(env, partes[1], 'forcar', quem)
    await env.BOT.put('fechando', '1', { expirationTtl: PEDIDO_VALE })
    return json({ type: 7, data: { content: 'Pedido enviado: o servidor salva e fecha em ate 1 minuto.', components: [] } })
  }
  if (partes[0] === 'assumir' || partes[0] === 'resgatar') {
    if (partes[1] !== 'pc' && partes[1] !== 'mac') return msg('Botao invalido.', true)
    // Botao antigo: outro host pode ter aberto sem o bot saber. 2 s: o Discord espera a resposta por 3.
    if (Object.values(await hosts(env)).some((h) => h.rodando) || await abertoPeloTunel(2000)) return json({ type: 7, data: { content: 'O servidor ja esta aberto.', components: [] } })
    await pedir(env, partes[1], partes[0], quem)
    return json({ type: 7, data: { content: `Abrindo no ${partes[1].toUpperCase()}. Aviso no canal quando abrir; sem aviso em 20 minutos, veja a janela do servidor nele.`, components: [] } })
  }
  if (['entrar', 'entrar-sem', 'barrar'].includes(partes[0])) return responderFora(env, partes[0], partes[1])
  if (partes[0] === 'agora' || partes[0] === 'mandar') {
    const p = await env.BOT.get('pedido:mac', 'json')
    if (p?.acao !== 'ligar') return json({ type: 7, data: { content: 'O pedido ja foi para o Mac ou venceu.', components: [] } })
    if (partes[0] === 'agora') {
      await pedir(env, 'mac', 'ligar', partes[1])
      return json({ type: 7, data: { content: 'Abrindo no MAC. Uns 5 minutos.', components: [] } })
    }
    await env.BOT.delete('pedido:mac')
    // A tomada demora mais que os 3 s do Discord: o resultado vai em outra mensagem.
    ctx.waitUntil(ligarPc(env, partes[1], true).catch((e) => avisarDono(env, `Deu erro no PC: ${e.message}`)))
    return json({ type: 7, data: { content: 'Mandando para o PC.', components: [] } })
  }
  if (partes[0] === 'recusar') {
    if (Object.values(await hosts(env)).some((h) => h.rodando)) return json({ type: 7, data: { content: 'O servidor ja abriu. Para fechar, use /desligar.', components: [] } })
    await esquecerPc(env)
    ctx.waitUntil(noCanal(env, 'O dono nao pode abrir o servidor agora.'))
    return json({ type: 7, data: { content: `O dono recusou o pedido de ${await nomeDe(env, partes[1])}.`, components: [], allowed_mentions: { parse: [] } } })
  }
  const [, host, pediu] = partes
  if (host !== 'pc' && host !== 'mac') return msg('Botao invalido.', true)
  if (Object.values(await hosts(env)).some((h) => h.rodando)) return json({ type: 7, data: { content: 'O servidor ja esta aberto.', components: [] } })
  if (host === 'mac') {
    await esquecerPc(env)
    await pedir(env, 'mac', 'ligar', pediu)
  } else {
    // O PC pode ter desligado depois da pergunta: confere a tomada. Demora mais que os 3 s do Discord.
    ctx.waitUntil(ligarPc(env, pediu, true).catch((e) => avisarDono(env, `Deu erro no PC: ${e.message}`)))
  }
  ctx.waitUntil(guardarAbrindo(env, ABRINDO))
  return json({ type: 7, data: { content: `Abrindo no ${host.toUpperCase()} (pedido de ${await nomeDe(env, pediu)}). Uns 5 minutos.`, components: [], allowed_mentions: { parse: [] } } })
}

// Troca de host: pergunta ao dono, no privado, se outra maquina assume. So entra quem mandou assumir=1 (ASSUMIR no config.env
// e memoria livre). "assumir" espera o mundo chegar; "resgatar" e para queda e pega a ultima copia.
async function oferecer(env, saiu, acao) {
  const h = await hosts(env)
  if (Object.values(h).some((x) => x.rodando)) return
  const livres = Object.keys(h).filter((n) => n !== saiu && h[n].assumir)
  const motivo = acao === 'resgatar' ? `O servidor (${saiu}) parou de responder com gente jogando.` : `O servidor (${saiu}) fechou com gente jogando.`
  const { id } = await discord(env, '/users/@me/channels', 'POST', { recipient_id: env.DONO })
  await discord(env, `/channels/${id}/messages`, 'POST', livres.length ? {
    content: `${motivo} Abrir em outro computador?${acao === 'resgatar' ? ' Volta da ultima copia do mundo: o que foi feito depois dela se perde.' : ''}`,
    components: [{ type: 1, components: livres.map((n) => ({ type: 2, style: 3, label: `Abrir no ${n.toUpperCase()}`, custom_id: `${acao}:${n}` })) }],
  } : { content: `${motivo} Nenhum outro computador esta disponivel para assumir.` })
}

// Roda a cada 5 min (wrangler.toml): host sem sinal ha uns 5 a 10 min e tunel fechado = caiu. Avisa uma vez.
async function conferirQueda(env) {
  const atual = await env.BOT.get('aberto')
  if (!atual || (await hosts(env))[atual] || (await abertoPeloTunel())) return
  const ultimo = await env.BOT.get(`host:${atual}`, 'json')
  await env.BOT.put('aberto', '')
  await noCanal(env, 'O servidor caiu.')
  if (ultimo?.jogadores !== 0) await oferecer(env, atual, 'resgatar')
}

// Prazos gratis que so aparecem no painel (docs/limites.md): confere ao meio-dia de Brasilia e avisa o dono no privado.
// Dominio: registrado em 18/11/2026, vale 1 ano e so renova com menos de 180 dias. Renovou: mudar a data.
const DOMINIO_RENOVAR = '2027-06-01'
async function conferirPrazos(env, quando) {
  const d = new Date(quando)
  if (d.getUTCHours() !== 15 || d.getUTCMinutes() >= 5) return
  if (d.getUTCDate() === 1 && d.toISOString().slice(0, 10) >= DOMINIO_RENOVAR) {
    await avisarDono(env, 'Hora de renovar o dominio minezada.dpdns.org, de graca: https://dash.domain.digitalplat.org')
  }
  try { await tomada(env) } catch (e) {
    // 28841002: o teste gratis da Tuya venceu.
    if (e.message.includes('28841002')) await avisarDono(env, 'O teste gratis da Tuya venceu e o bot nao liga mais o PC. Peca mais prazo em https://platform.tuya.com (Cloud > IoT Core > Extend Trial Period).')
  }
}

// Avisa no canal quando o servidor termina de abrir e quando fecha. KV "aberto" = host do ultimo aviso.
// Uma chave so: o PC que volta de uma queda nao anuncia "fechado" com o servidor aberto no Mac.
async function anunciar(env, nome, rodando, pronto, jogavam) {
  const atual = (await env.BOT.get('aberto')) ?? ''
  const novo = rodando && pronto ? nome : !rodando && atual === nome ? '' : atual
  if (novo === atual) return
  await env.BOT.put('aberto', novo)
  await noCanal(env, novo ? 'Servidor aberto, podem entrar.' : 'Servidor fechado.')
  if (novo) return
  // O dono mandou fechar com gente jogando: nao pergunta.
  if (await env.BOT.get('fechando')) return env.BOT.delete('fechando')
  if (jogavam > 0) await oferecer(env, nome, 'assumir')
}

// Host pergunta: ?nome=pc|mac&rodando=0|1&pronto=0|1&jogadores=N (-1 = nao sabe)&fora=nicks recusados pela whitelist
// &assumir=0|1 (pode receber o servidor de outro host)&casa=0|1|2 (so o Mac: 1 = na tomada e em uso, 2 = na tomada e sem ninguem usando).
// &etapa=...&pct=N&feito=MB&total=MB&falta=s: so enquanto abre, quando muda (ETAPAS).
// Resposta: {"acao": "ligar" | "desligar" | "forcar" | "assumir" | "resgatar" | null, "liberar": "Nick,Outro sem-original"}.
// "desligar" o host so cumpre com 0 jogadores; "forcar" (so o dono) fecha mesmo com gente.
async function host(req, env, ctx) {
  const auth = req.headers.get('authorization') ?? ''
  if (!(await iguais(auth, `Bearer ${env.HOST_TOKEN}`))) return json({ erro: 'sem permissao' }, 401)
  const u = new URL(req.url)
  const nome = u.searchParams.get('nome')
  if (nome !== 'pc' && nome !== 'mac') return json({ erro: 'nome' }, 400)
  const rodando = u.searchParams.get('rodando') === '1'
  const n = parseInt(u.searchParams.get('jogadores') ?? '', 10)
  const jogadores = Number.isInteger(n) && n >= 0 ? n : -1
  const casa = Number(/^[12]$/.exec(u.searchParams.get('casa') ?? '')?.[0] ?? 0)
  // KV gratis tem 1000 gravacoes por dia: so grava quando muda ou a cada 5 min.
  const antes = await env.BOT.get(`host:${nome}`, 'json')
  if (!antes || antes.rodando !== rodando || antes.jogadores !== jogadores || (antes.casa ?? 0) !== casa || Date.now() - antes.t > 300000) {
    await env.BOT.put(`host:${nome}`, JSON.stringify({ t: Date.now(), rodando, jogadores, casa, assumir: u.searchParams.get('assumir') === '1' }), { expirationTtl: 3600 })
  }
  if (rodando && await env.BOT.get('abrir:pc')) await env.BOT.delete('abrir:pc')
  ctx.waitUntil(anunciar(env, nome, rodando, u.searchParams.get('pronto') === '1', antes?.jogadores).catch((e) => console.log(`aviso: ${e.message}`)))
  const prog = lerProgresso(u.searchParams)
  if (prog) ctx.waitUntil(mostrarProgresso(env, prog).catch((e) => console.log(`progresso: ${e.message}`)))
  const guardado = await env.BOT.get(`pedido:${nome}`, 'json')
  // Hora no futuro: ainda esperando o dono responder.
  const p = guardado && guardado.t <= Date.now() ? guardado : null
  if (p) await env.BOT.delete(`pedido:${nome}`)
  // Aprovados so vao para quem esta com o servidor aberto: e ele que le o jogadores.txt.
  const liberar = rodando ? (await env.BOT.get('liberar', 'json')) ?? [] : []
  if (liberar.length) await env.BOT.delete('liberar')
  const fora = (u.searchParams.get('fora') ?? '').split(',').filter(Boolean).slice(0, 5)
  if (rodando && fora.length) ctx.waitUntil(perguntarFora(env, fora).catch((e) => console.log(`fora: ${e.message}`)))
  return json({ acao: p?.acao ?? null, quem: p?.quem ?? null, liberar: liberar.join(',') })
}

// Pecas do computador de cada jogador, mandadas pelo minezada.ps1 e minezada.sh. Sem login: so aceita o formato exato, e o
// resumo (/computadores) e so do dono. O IP nao e lido nem guardado.
const texto = (v) => typeof v === 'string' && /^[A-Za-z0-9 ._,()@+/-]{0,80}$/.test(v)
const inteiro = (max) => (v) => Number.isInteger(v) && v >= 0 && v <= max
const PECAS = {
  v: (v) => v === 1,
  id: (v) => typeof v === 'string' && /^[0-9a-f]{32}$/.test(v),
  sistema: texto, processador: texto, nucleos: inteiro(1024), ram_mb: inteiro(4194304), video: texto, disco_livre_gb: inteiro(1000000),
  tela: (v) => typeof v === 'string' && /^(\d{3,5}x\d{3,5})?$/.test(v),
  jogo_mb: inteiro(4194304), perfil: texto,
  pack: (v) => typeof v === 'string' && /^[0-9.]{0,20}$/.test(v),
  erro: (v) => v === null || typeof v === 'boolean',
  atrasos: (v) => v === null || inteiro(1000000)(v),
}
async function computador(req, env) {
  // Sem tamanho declarado nao le o corpo.
  const tamanho = Number(req.headers.get('content-length') ?? Infinity)
  if (!(tamanho <= 2048)) return new Response('', { status: 413 })
  const c = await req.json().catch(() => null)
  const campos = Object.keys(PECAS)
  if (!c || typeof c !== 'object' || Object.keys(c).length !== campos.length || !campos.every((k) => Object.hasOwn(c, k) && PECAS[k](c[k]))) return new Response('', { status: 400 })
  const { v, id, ...pecas } = c
  const antes = await env.BOT.get(`computador:${id}`, 'json')
  // O KV gratis tem 1000 gravacoes por dia, divididas com o /host: 40 computadores, uma gravacao a cada 3 h por computador.
  // shortcut: a lista do KV demora a atualizar e envios ao mesmo tempo podem passar de 40; usar Durable Object se abusarem.
  if (antes ? Date.now() - antes.t < 3 * 3600000 : (await env.BOT.list({ prefix: 'computador:' })).keys.length >= 40) return new Response('', { status: 429 })
  await env.BOT.put(`computador:${id}`, JSON.stringify({ t: Date.now(), ...pecas }), { expirationTtl: 90 * 86400 })
  return new Response(null, { status: 204 })
}
async function resumoComputadores(env) {
  const { keys } = await env.BOT.list({ prefix: 'computador:' })
  const todos = (await Promise.all(keys.map(async (k) => ({ id: k.name.slice(11, 15), ...(await env.BOT.get(k.name, 'json')) })))).filter((c) => c.t)
  if (!todos.length) return 'Nenhum computador enviou as pecas ainda.'
  const gb = (mb) => Math.round(mb / 102.4) / 10
  // Menos memoria primeiro: o mais fraco define a meta do pack.
  const linhas = todos.sort((a, b) => a.ram_mb - b.ram_mb).map((c) => [
    c.id, c.sistema, c.processador, `${c.nucleos} nucleos`, `${gb(c.ram_mb)} GB`, c.video, c.tela, `${c.disco_livre_gb} GB livres`,
    `jogo ${gb(c.jogo_mb)} GB`, c.perfil, c.pack, c.erro ? 'fechou com erro' : '', c.atrasos ? `${c.atrasos} atrasos` : '',
    `ha ${Math.floor((Date.now() - c.t) / 86400000)} d`,
  ].filter(Boolean).join(' | '))
  // O Discord aceita 2000 caracteres por mensagem.
  let r = `${todos.length} computadores:`, n = 0
  for (const l of linhas) { if (r.length + l.length > 1900) break; r += `\n${l}`; n++ }
  return n < linhas.length ? `${r}\ne mais ${linhas.length - n}.` : r
}

// Quem tentou entrar sem estar na whitelist: o host manda o nick e so o dono aprova ou recusa, por botao no privado.
// KV "fora" = { nick: { t, estado } }, uma chave so. Espera antes de perguntar de novo sobre o mesmo nick, em horas.
const NICK = /^[A-Za-z0-9_]{3,16}$/
const FORA_VALE = { perguntado: 24, aprovado: 0.25, recusado: 30 * 24 }
const FORA_MAX = 20              // perguntas abertas ao mesmo tempo: nick inventado nao enche o privado nem o KV
async function lerFora(env) {
  const todos = Object.entries((await env.BOT.get('fora', 'json')) ?? {})
  return Object.fromEntries(todos.filter(([, f]) => Date.now() - f.t < FORA_VALE[f.estado] * 3600000))
}
const gravarFora = (env, fora) => env.BOT.put('fora', JSON.stringify(fora))
async function contaOriginal(nick) {
  const r = await fetch(`https://api.mojang.com/users/profiles/minecraft/${nick}`, { signal: AbortSignal.timeout(5000) }).catch(() => null)
  return r?.status === 200 ? 'Existe conta original com esse nick. Se a pessoa nao e a dona da conta, use "Aprovar sem original".'
    : r?.status === 404 ? 'Nao existe conta original com esse nick.' : 'Nao consegui ver se o nick tem conta original.'
}
async function perguntarFora(env, nicks) {
  for (const nick of nicks) {
    // Le de novo a cada nick: o dono pode ter respondido enquanto a pergunta anterior era enviada.
    const fora = await lerFora(env)
    // PlayitProbe e o teste do tunel, nao uma pessoa.
    if (!NICK.test(nick) || nick === 'PlayitProbe' || Object.hasOwn(fora, nick.toLowerCase())) continue
    if (Object.values(fora).filter((f) => f.estado === 'perguntado').length >= FORA_MAX) return
    // Grava antes de perguntar: com o KV sem cota, nao repete a mensagem a cada 30 s.
    fora[nick.toLowerCase()] = { t: Date.now(), estado: 'perguntado' }
    await gravarFora(env, fora)
    const corpo = {
      content: `\`${nick}\` tentou entrar no servidor e nao esta liberado. ${await contaOriginal(nick)}`,
      allowed_mentions: { parse: [] },
      components: [{ type: 1, components: [
        { type: 2, style: 3, label: 'Aprovar', custom_id: `entrar:${nick}` },
        { type: 2, style: 1, label: 'Aprovar sem original', custom_id: `entrar-sem:${nick}` },
        { type: 2, style: 4, label: 'Recusar', custom_id: `barrar:${nick}` },
      ] }],
    }
    const { id } = await discord(env, '/users/@me/channels', 'POST', { recipient_id: env.DONO })
    await discord(env, `/channels/${id}/messages`, 'POST', corpo)
  }
}
async function responderFora(env, acao, nick) {
  if (!NICK.test(nick ?? '')) return msg('Botao invalido.', true)
  const aprovado = acao !== 'barrar'
  if (aprovado) {
    const linha = acao === 'entrar-sem' ? `${nick} sem-original` : nick
    const fila = (await env.BOT.get('liberar', 'json')) ?? []
    await env.BOT.put('liberar', JSON.stringify([...fila.filter((l) => l.split(' ')[0] !== nick), linha]))
  }
  await gravarFora(env, { ...(await lerFora(env)), [nick.toLowerCase()]: { t: Date.now(), estado: aprovado ? 'aprovado' : 'recusado' } })
  const content = !aprovado ? `\`${nick}\` recusado. Nao pergunto de novo por 30 dias.`
    : `\`${nick}\` aprovado${acao === 'entrar-sem' ? ' sem original' : ''}. Pode entrar em uns 2 minutos, com o servidor aberto.`
  return json({ type: 7, data: { content, components: [] } })
}

export default {
  async scheduled(evento, env) {
    await conferirQueda(env)
    // Antes do passarParaPc: o pedido que ele cria agora ainda nao conta.
    await insistirPc(env).catch((e) => console.log(`pc: ${e.message}`))
    await passarParaPc(env).catch((e) => console.log(`mac: ${e.message}`))
    await conferirAbertura(env).catch((e) => console.log(`abrir: ${e.message}`))
    await conferirProgresso(env).catch((e) => console.log(`progresso: ${e.message}`))
    await desligarTomada(env).catch((e) => console.log(`tomada: ${e.message}`))
    await conferirPrazos(env, evento.scheduledTime)
  },
  async fetch(req, env, ctx) {
    const u = new URL(req.url)
    if (u.pathname === '/host' && req.method === 'GET') return host(req, env, ctx)
    if (u.pathname === '/computador' && req.method === 'POST') return computador(req, env)
    if (u.pathname !== '/' || req.method !== 'POST') return new Response('', { status: 404 })
    const corpo = await req.text()
    if (!(await assinaturaOk(req, corpo, env))) return new Response('assinatura invalida', { status: 401 })
    const i = JSON.parse(corpo)
    if (i.type === 1) return json({ type: 1 })
    if (i.type === 2) return comando(env, i, ctx)
    if (i.type === 3) return botao(env, i, ctx)
    return new Response('', { status: 400 })
  },
}
