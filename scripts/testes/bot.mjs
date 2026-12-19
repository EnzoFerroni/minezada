// Avisos do bot: abre e fecha uma vez so, e o host que volta nao anuncia o servidor do outro.
import assert from 'node:assert'
import worker from '../../bot/worker.js'

crypto.subtle.timingSafeEqual ??= (a, b) => Buffer.from(a).equals(Buffer.from(b))
const kv = new Map(), avisos = []
const env = {
  HOST_TOKEN: 'x', CANAL: '1',
  BOT: {
    get: async (k, tipo) => { const v = kv.get(k) ?? null; return tipo === 'json' && v ? JSON.parse(v) : v },
    put: async (k, v) => { kv.set(k, v) },
    delete: async (k) => { kv.delete(k) },
    list: async ({ prefix }) => ({ keys: [...kv.keys()].filter((k) => k.startsWith(prefix)).map((name) => ({ name })) }),
  },
}
globalThis.fetch = async (url, o) => { avisos.push(JSON.parse(o.body).content); return new Response('{}') }
async function host(nome, rodando, pronto) {
  const fim = []
  const req = new Request(`https://bot/host?nome=${nome}&rodando=${rodando}&pronto=${pronto}&jogadores=0`, { headers: { authorization: 'Bearer x' } })
  assert.equal((await worker.fetch(req, env, { waitUntil: (p) => fim.push(p) })).status, 200)
  await Promise.all(fim)
}
await host('mac', 0, 0); assert.equal(avisos.length, 0)
await host('mac', 1, 0); assert.equal(avisos.length, 0)
await host('mac', 1, 1); await host('mac', 1, 1)
assert.deepEqual(avisos, ['Servidor aberto, podem entrar.'])
await host('mac', 1, 0); await host('pc', 0, 0)
assert.equal(avisos.length, 1)
await host('mac', 0, 0); await host('mac', 0, 0)
assert.deepEqual(avisos.slice(1), ['Servidor fechado.'])

// Pecas dos computadores: so o formato exato entra, uma gravacao a cada 3 h, e o resumo e so do dono.
const pecas = {
  v: 1, id: 'a'.repeat(32), sistema: 'macOS 27.2.1 arm64', processador: 'Apple M4', nucleos: 10, ram_mb: 24576, video: 'Apple M4', disco_livre_gb: 170,
  tela: '3024x1964', jogo_mb: 6144, perfil: '3 - Medio', pack: '2026.12.15.15', erro: false, atrasos: 0,
}
async function enviar(corpo, tamanho) {
  const body = typeof corpo === 'string' ? corpo : JSON.stringify(corpo)
  const headers = tamanho === null ? {} : { 'content-length': String(tamanho ?? body.length) }
  return (await worker.fetch(new Request('https://bot/computador', { method: 'POST', body, headers }), env, {})).status
}
const { tela, ...semTela } = pecas
for (const ruim of ['', 'null', '[]', '{', semTela, { ...pecas, nick: 'x' }, { ...pecas, id: 'A'.repeat(32) }, { ...pecas, ram_mb: '8' }, { ...pecas, nucleos: -1 },
  { ...pecas, video: '<@1>' }, { ...pecas, video: 'a\nb' }, { ...pecas, processador: 'x'.repeat(81) }, { ...pecas, tela: '1x1' }, { ...pecas, erro: 1 }, { ...pecas, atrasos: 0.5 }]) {
  assert.equal(await enviar(ruim), 400, JSON.stringify(ruim))
}
assert.equal(await enviar(pecas, 2049), 413)
assert.equal(await enviar(pecas, null), 413)
assert.equal([...kv.keys()].filter((k) => k.startsWith('computador:')).length, 0)
assert.equal(await enviar(pecas), 204)
assert.equal(await enviar({ ...pecas, atrasos: 3 }), 429)
const chave = `computador:${pecas.id}`
assert.deepEqual(Object.keys(JSON.parse(kv.get(chave))).sort(), ['t', ...Object.keys(pecas).filter((k) => k !== 'v' && k !== 'id')].sort())
kv.set(chave, JSON.stringify({ ...JSON.parse(kv.get(chave)), t: Date.now() - 4 * 3600000 }))
assert.equal(await enviar({ ...pecas, atrasos: 3, erro: null }), 204)

const par = await crypto.subtle.generateKey('Ed25519', true, ['sign', 'verify'])
Object.assign(env, { DONO: '10', AMIGOS: '20', PUBLIC_KEY: Buffer.from(await crypto.subtle.exportKey('raw', par.publicKey)).toString('hex') })
async function resumo(quem) {
  const body = JSON.stringify({ type: 2, channel_id: '1', member: { user: { id: quem } }, data: { name: 'computadores' } })
  const sig = Buffer.from(await crypto.subtle.sign('Ed25519', par.privateKey, Buffer.from('1' + body))).toString('hex')
  const r = await worker.fetch(new Request('https://bot/', { method: 'POST', body, headers: { 'x-signature-ed25519': sig, 'x-signature-timestamp': '1' } }), env, {})
  return (await r.json()).data
}
assert.match((await resumo('10')).content, /^1 computadores:\naaaa \| macOS 27\.2\.1 arm64 \| Apple M4 \| 10 nucleos \| 24 GB .*3 atrasos/)
assert.equal((await resumo('10')).flags, 64)
assert.equal((await resumo('20')).content, 'So o dono usa este comando.')
for (let n = 1; n < 40; n++) assert.equal(await enviar({ ...pecas, ram_mb: 8192, processador: 'x'.repeat(80), id: String(n).padStart(32, '0') }), 204)
assert.equal(await enviar({ ...pecas, id: 'b'.repeat(32) }), 429)
const cheio = (await resumo('10')).content
assert.ok(cheio.length <= 2000 && /\ne mais \d+\.$/.test(cheio))

// Whitelist pelo Discord: pergunta uma vez por nick, so o dono responde, e o aprovado vai uma vez para o host aberto.
const dms = []
let contaMojang = 404
globalThis.fetch = async (url, o) => {
  if (new URL(url).hostname === 'api.mojang.com') return new Response('{}', { status: contaMojang })
  if (url.endsWith('/users/@me/channels')) { assert.equal(JSON.parse(o.body).recipient_id, '10'); return new Response('{"id":"dm"}') }
  assert.ok(url.endsWith('/channels/dm/messages'), url)
  dms.push(JSON.parse(o.body))
  return new Response('{}')
}
async function aberto(fora, rodando = 1) {
  const fim = []
  const req = new Request(`https://bot/host?nome=pc&rodando=${rodando}&pronto=0&jogadores=1&fora=${fora}`, { headers: { authorization: 'Bearer x' } })
  const r = await (await worker.fetch(req, env, { waitUntil: (p) => fim.push(p) })).json()
  await Promise.all(fim)
  return r
}
async function clicar(custom_id, quem = '10') {
  const body = JSON.stringify({ type: 3, user: { id: quem }, data: { custom_id } })
  const sig = Buffer.from(await crypto.subtle.sign('Ed25519', par.privateKey, Buffer.from('1' + body))).toString('hex')
  const r = await worker.fetch(new Request('https://bot/', { method: 'POST', body, headers: { 'x-signature-ed25519': sig, 'x-signature-timestamp': '1' } }), env, { waitUntil: () => {} })
  return (await r.json()).data.content
}
await aberto('Amigo_1', 0); assert.equal(dms.length, 0)
assert.equal((await aberto('Amigo_1,PlayitProbe,ab,<@1>')).liberar, ''); await aberto('amigo_1')
assert.equal(dms.length, 1)
assert.match(dms[0].content, /`Amigo_1`.*Nao existe conta original/)
assert.deepEqual(dms[0].components[0].components.map((b) => b.custom_id), ['entrar:Amigo_1', 'entrar-sem:Amigo_1', 'barrar:Amigo_1'])
assert.equal(await clicar('entrar:Amigo_1', '20'), 'So o dono responde isto.')
assert.equal(await clicar('entrar:a b'), 'Botao invalido.')
assert.equal(kv.has('liberar'), false)
contaMojang = 200
await aberto('Outro'); assert.match(dms[1].content, /Existe conta original/)
assert.match(await clicar('entrar:Amigo_1'), /aprovado\./); assert.match(await clicar('entrar-sem:Outro'), /aprovado sem original/)
assert.equal((await aberto('', 0)).liberar, '')
assert.equal((await aberto('')).liberar, 'Amigo_1,Outro sem-original'); assert.equal((await aberto('')).liberar, '')
await aberto('Chato'); assert.match(await clicar('barrar:Chato'), /recusado/); await aberto('Chato')
assert.equal(dms.length, 3)
// Aprovado que nao chegou ao host: depois de 15 min pergunta de novo. Muitos nicks: para em 20 perguntas abertas.
const fora = JSON.parse(kv.get('fora')); fora.amigo_1.t -= 16 * 60000; kv.set('fora', JSON.stringify(fora))
await aberto('Amigo_1'); assert.equal(dms.length, 4)
for (let n = 0; n < 30; n++) await aberto(`falso${n}`)
assert.equal(Object.values(JSON.parse(kv.get('fora'))).filter((f) => f.estado === 'perguntado').length, 20)
console.log('ok')

// Troca de host: pergunta so ao dono e so com gente jogando; um toque manda o pedido ao host livre.
const canal = [], privado = []
let tunel = 530
globalThis.fetch = async (url, o) => {
  if (url.startsWith('https://mc.')) return { status: tunel }
  if (url.endsWith('/users/@me/channels')) return new Response('{"id":"dm"}')
  ;(url.endsWith('/channels/dm/messages') ? privado : canal).push(JSON.parse(o.body))
  return new Response('{}')
}
async function sinal(nome, rodando, jogadores, assumir = 1) {
  const fim = []
  const req = new Request(`https://bot/host?nome=${nome}&rodando=${rodando}&pronto=${rodando}&jogadores=${jogadores}&assumir=${assumir}`, { headers: { authorization: 'Bearer x' } })
  const r = await (await worker.fetch(req, env, { waitUntil: (p) => fim.push(p) })).json()
  await Promise.all(fim)
  return r.acao
}
const limpa = () => { kv.clear(); canal.length = privado.length = 0 }
const botoes = (m) => m.components?.[0].components.map((b) => b.custom_id)
const passou = (nome) => kv.set(`host:${nome}`, JSON.stringify({ ...JSON.parse(kv.get(`host:${nome}`)), t: Date.now() - 700000 }))

limpa(); await sinal('mac', 0, -1); await sinal('pc', 1, 3); await sinal('pc', 0, -1); await sinal('pc', 0, -1)
assert.equal(privado.length, 1); assert.deepEqual(botoes(privado[0]), ['assumir:mac'])
assert.match(await clicar('assumir:mac', '20'), /So o dono/); assert.equal(await sinal('mac', 0, -1), null)
assert.match(await clicar('assumir:mac'), /Abrindo no MAC/)
assert.equal(await sinal('pc', 0, -1), null); assert.equal(await sinal('mac', 0, -1), 'assumir'); assert.equal(await sinal('mac', 0, -1), null)
await sinal('mac', 1, 0); assert.match(await clicar('assumir:pc'), /ja esta aberto/)

limpa(); await sinal('mac', 0, -1); await sinal('pc', 1, 0); await sinal('pc', 0, -1); assert.equal(privado.length, 0)
limpa(); await sinal('mac', 0, -1); await sinal('pc', 1, 3); await clicar('forcar:pc'); await sinal('pc', 0, -1)
assert.equal(privado.length, 0); assert.equal(kv.has('fechando'), false)
limpa(); await sinal('mac', 0, -1, 0); await sinal('pc', 1, 3); await sinal('pc', 0, -1)
assert.equal(botoes(privado[0]), undefined); assert.match(privado[0].content, /Nenhum outro/)

limpa(); await worker.scheduled({}, env); assert.equal(canal.length, 0)
await sinal('mac', 0, -1); await sinal('pc', 1, 3); canal.length = 0
await worker.scheduled({}, env); assert.equal(canal.length, 0)
passou('pc'); tunel = 101; await worker.scheduled({}, env); assert.equal(canal.length, 0)
tunel = 530; await worker.scheduled({}, env); await worker.scheduled({}, env)
assert.equal(canal.length, 1); assert.match(canal[0].content, /caiu/)
assert.equal(privado.length, 1); assert.deepEqual(botoes(privado[0]), ['resgatar:mac'])
limpa(); await sinal('mac', 0, -1); await sinal('pc', 1, 0); passou('pc'); await worker.scheduled({}, env); assert.equal(privado.length, 0)
console.log('ok: troca de host')

// Prazos: dominio no dia 1, so na primeira passada do meio-dia, e Tuya vencida.
const fetchAntes = globalThis.fetch
let tuyaErro = null
globalThis.fetch = async (url, o) => {
  if (!String(url).includes('tuyaus')) return fetchAntes(url, o)
  if (tuyaErro) return new Response(JSON.stringify({ success: false, code: tuyaErro, msg: 'x' }))
  return new Response(JSON.stringify({ success: true, result: String(url).includes('/status') ? [] : { access_token: 't' } }))
}
Object.assign(env, { TUYA_ID: 'a', TUYA_SECRET: 'b', TUYA_DEVICE: 'c' })
const passada = async (q) => { limpa(); await worker.scheduled({ scheduledTime: Date.parse(q) }, env); return privado.map((m) => m.content) }
assert.equal((await passada('2027-05-01T15:00:00Z')).length, 0)
assert.equal((await passada('2027-06-01T15:05:00Z')).length, 0)
assert.match((await passada('2027-06-01T15:00:00Z'))[0], /dominio/)
tuyaErro = 1106; assert.equal((await passada('2027-01-02T15:00:00Z')).length, 0)
tuyaErro = 28841002; assert.match((await passada('2027-01-02T15:00:00Z'))[0], /Tuya/)
assert.equal((await passada('2027-01-02T16:00:00Z')).length, 0)
console.log('ok: prazos')

// /ligar: o Mac em casa vem primeiro; se ele nao buscar o pedido em 2 min, liga o PC.
tuyaErro = null
const respostas = []
const fetchTuya = globalThis.fetch
globalThis.fetch = async (url, o) => {
  if (String(url).includes('/api/v10/users/2')) return new Response(JSON.stringify({ username: 'ana', global_name: 'Ana *_<@1>' }))
  if (String(url).includes('/webhooks/')) { respostas.push(JSON.parse(o.body).content); return new Response('{}') }
  return fetchTuya(url, o)
}
const relogio = globalThis.setTimeout
globalThis.setTimeout = (f, ms) => relogio(f, [5000, 15000, 30000].includes(ms) ? 0 : ms)
env.APPLICATION_ID = '9'
const casa = async (n) => (await worker.fetch(new Request(`https://bot/host?nome=mac&rodando=0&casa=${n}`, { headers: { authorization: 'Bearer x' } }), env, { waitUntil: () => {} })).json()
async function pedeLigar(quem, n) {
  limpa(); respostas.length = 0
  if (n !== null) await casa(n)
  const fim = []
  const body = JSON.stringify({ type: 2, token: 'k', channel_id: '1', member: { user: { id: quem } }, data: { name: 'ligar' } })
  const sig = Buffer.from(await crypto.subtle.sign('Ed25519', par.privateKey, Buffer.from('1' + body))).toString('hex')
  await worker.fetch(new Request('https://bot/', { method: 'POST', body, headers: { 'x-signature-ed25519': sig, 'x-signature-timestamp': '1' } }), env, { waitUntil: (p) => fim.push(p) })
  await Promise.all(fim)
  return ['mac', 'pc'].filter((h) => kv.has(`pedido:${h}`)).join()
}
const envelhecer = () => kv.set('pedido:mac', JSON.stringify({ ...JSON.parse(kv.get('pedido:mac')), t: Date.now() - 130000 }))
assert.equal(await pedeLigar('20', 2), 'mac'); assert.deepEqual(respostas, ['Pedido feito.'])
assert.deepEqual(canal.map((m) => [m.content, m.flags]), [['Servidor abrindo, uns 5 minutos.', 4096]]); assert.match(privado[0].content, /no Mac/)
assert.equal((await casa(2)).acao, 'ligar')
// Dono usando: espera 2 min; ele adianta, manda para o PC ou nao responde.
const semEspera = () => kv.set('pedido:mac', JSON.stringify({ ...JSON.parse(kv.get('pedido:mac')), t: Date.now() - 1000 }))
assert.equal(await pedeLigar('20', 1), 'mac'); assert.deepEqual(botoes(privado[0]), ['agora:20', 'mandar:20'])
assert.equal((await casa(1)).acao, null); semEspera(); assert.equal((await casa(1)).acao, 'ligar')
assert.match(await clicar('mandar:20'), /ja foi para o Mac/)
await pedeLigar('20', 1); await clicar('agora:20'); assert.equal((await casa(1)).acao, 'ligar')
let estado = [], comandos = []
const semTomada = globalThis.fetch
globalThis.fetch = async (url, o) => {
  if (String(url).endsWith('/status')) return new Response(JSON.stringify({ success: true, result: estado }))
  if (String(url).endsWith('/commands')) comandos.push(JSON.parse(o.body).commands[0].value)
  return semTomada(url, o)
}
const consumo = (ligada, potencia) => [{ code: 'switch_1', value: ligada }, { code: 'cur_power', value: potencia }]
for (const pcLigado of [false, true]) {
  estado = consumo(true, pcLigado ? 950 : 0)
  await pedeLigar('20', 1); if (pcLigado) await sinal('pc', 0, -1)
  privado.length = 0
  assert.match(await clicar('mandar:20', '20'), /So o dono/); assert.match(await clicar('mandar:20'), /Mandando/)
  await new Promise((r) => relogio(r, 50))
  assert.equal(kv.has('pedido:mac'), false); assert.equal(kv.has('pedido:pc'), true)
  assert.match(privado[0].content, pcLigado ? /Abrindo no PC/ : /Liguei o PC/)
}
estado = []
assert.equal(await pedeLigar('10', 0), 'pc'); assert.equal(await pedeLigar('20', null), 'pc'); assert.match(privado[0].content, /Liguei o PC/)
// Nome sem formatacao e mencao; sem resposta da API fica a mencao.
assert.match(privado[0].content, /pedido de \*\*Ana 1\*\* \(<@20>\)/)
await pedeLigar('10', 0); assert.match(privado[0].content, /pedido de <@10>/)
await pedeLigar('20', 2); await worker.scheduled({}, env); assert.equal(kv.has('pedido:pc'), false)
envelhecer(); await worker.scheduled({}, env); await worker.scheduled({}, env)
assert.equal(kv.has('pedido:mac'), false); assert.equal(kv.has('pedido:pc'), true)
assert.equal(canal.length, 1); assert.match(privado[1].content, /Mac nao respondeu/); assert.match(privado[2].content, /Liguei o PC/)
await pedeLigar('20', 2); envelhecer(); tunel = 101; await worker.scheduled({}, env)
assert.equal(kv.has('pedido:pc'), false); assert.equal(canal.length, 1)
// PC que nao ligou: depois de 3 min corta e religa a tomada de novo. Com consumo, pedido novo ou ja buscado, nao mexe.
tunel = 530
for (const [ligada, potencia, idade, acao, esperado] of [
  [true, 0, 200, 'ligar', [false, true]], [false, 0, 200, 'ligar', [true]],
  [true, 950, 200, 'ligar', []], [true, 0, 60, 'ligar', []], [true, 0, 200, 'desligar', []], [true, 0, 200, null, []],
]) {
  limpa(); comandos = []; estado = [{ code: 'switch_1', value: ligada }, { code: 'cur_power', value: potencia }]
  if (acao) kv.set('pedido:pc', JSON.stringify({ acao, quem: '20', t: Date.now() - idade * 1000 }))
  await worker.scheduled({}, env)
  assert.deepEqual(comandos, esperado); assert.equal(privado.length, esperado.length ? 1 : 0)
  assert.equal(kv.has('pedido:pc'), acao !== null)
}
// PC desligado ha mais de 10 min: desliga a tomada, menos com consumo (tambem na segunda leitura), sinal recente ou pedido.
const desligada = [{ code: 'switch_1', value: false }], ociosa = [{ code: 'switch_1', value: true }, { code: 'cur_power', value: 0 }]
const emUso = [{ code: 'switch_1', value: true }, { code: 'cur_power', value: 950 }]
for (const [leituras, idade, pedido, esperado] of [
  [[ociosa, ociosa], 700, false, [false]], [[ociosa, emUso], 700, false, []], [[emUso, emUso], 700, false, []],
  [[desligada, desligada], 700, false, []], [[ociosa, ociosa], 60, false, []], [[ociosa, ociosa], null, false, []], [[ociosa, ociosa], 700, true, []],
]) {
  limpa(); comandos = []
  const fila = [...leituras]
  const comFila = globalThis.fetch
  globalThis.fetch = async (url, o) => { if (String(url).endsWith('/status')) estado = fila.shift() ?? estado; return comFila(url, o) }
  if (idade !== null) kv.set('host:pc', JSON.stringify({ t: Date.now() - idade * 1000, rodando: false, jogadores: -1 }))
  if (pedido) kv.set('pedido:pc', JSON.stringify({ acao: 'ligar', quem: '20', t: Date.now() }))
  await worker.scheduled({}, env)
  assert.deepEqual(comandos, esperado)
  globalThis.fetch = comFila
}
// PC ligado e sem Mac: avisa no privado e abre em 2 min; recusa cancela e avisa o canal sem detalhe.
tunel = 530; limpa(); await sinal('pc', 0, -1); estado = consumo(true, 950); comandos = []
const guarda = new Map(kv); const limpaAntes = kv.clear; kv.clear = () => { limpaAntes.call(kv); for (const [a, b] of guarda) kv.set(a, b) }
assert.equal(await pedeLigar('20', null), 'pc'); assert.equal(canal.length, 0); assert.match(respostas[0], /abre em 2 minutos/)
assert.equal(await sinal('pc', 0, -1), null)
assert.deepEqual(botoes(privado[0]), ['abrir:pc:20', 'abrir:mac:20', 'recusar:20'])
await clicar('recusar:20'); assert.deepEqual(canal.map((m) => m.content), ['O dono nao pode abrir o servidor agora.'])
assert.equal(kv.has('pedido:pc'), false); assert.equal(kv.has('abrir:pc'), false)
const vence = (k, s) => kv.set(k, JSON.stringify({ ...JSON.parse(kv.get(k)), t: Date.now() - s * 1000 }))
const espera = () => new Promise((r) => relogio(r, 50))
// Dono nao respondeu: abre sozinho.
await pedeLigar('20', null); vence('pedido:pc', 1); assert.equal(await sinal('pc', 0, -1), 'ligar'); assert.deepEqual(comandos, [])
// Com um pedido em andamento, outro /ligar nao pergunta de novo.
guarda.set('abrir:pc', kv.get('abrir:pc')); await pedeLigar('20', null); guarda.delete('abrir:pc')
assert.match(respostas[0], /ja esta abrindo/); assert.equal(privado.length, 0)
// PC desligado ha menos de 10 min (sinal ainda vale): liga a tomada sem perguntar.
estado = consumo(true, 0); assert.equal(await pedeLigar('20', null), 'pc')
assert.deepEqual(comandos, [false, true]); assert.equal(botoes(privado[0]), undefined); assert.match(privado[0].content, /Liguei o PC/)
// PC desligou depois da pergunta: o botao e o agendamento ligam a tomada.
for (const agir of [() => clicar('abrir:pc:20'), () => worker.scheduled({}, env)]) {
  estado = consumo(true, 950); await pedeLigar('20', null); estado = consumo(true, 0); comandos = []
  await agir(); await espera()
  assert.deepEqual(comandos, [false, true]); assert.ok(JSON.parse(kv.get('pedido:pc')).t <= Date.now())
}
// Pedido buscado e servidor fechado depois de 10 min: tenta mais uma vez e depois avisa. Servidor aberto encerra o pedido.
await pedeLigar('20', null); kv.delete('pedido:pc'); comandos = []; await worker.scheduled({}, env); assert.deepEqual(comandos, [])
vence('abrir:pc', 700); await worker.scheduled({}, env); assert.deepEqual(comandos, [false, true]); assert.equal(kv.has('pedido:pc'), true)
kv.delete('pedido:pc'); vence('abrir:pc', 700); canal.length = 0; await worker.scheduled({}, env)
assert.deepEqual(canal.map((m) => m.content), ['Nao consegui abrir o servidor. Ja avisei o dono.']); assert.equal(kv.has('abrir:pc'), false)
await pedeLigar('20', null); await sinal('pc', 1, 0); assert.equal(kv.has('abrir:pc'), false)
console.log('ok: Mac primeiro')

// Progresso da abertura: edita a mensagem do /ligar, cria uma se nao houve /ligar, e encerra ao abrir ou falhar.
const edicoes = [], semEdicao = globalThis.fetch
let criadas = 0
globalThis.fetch = async (url, o) => {
  if (o?.method === 'PATCH' && String(url).includes('/channels/1/messages/')) { edicoes.push([String(url).split('/').pop(), JSON.parse(o.body).content]); return new Response('{}') }
  const r = await semEdicao(url, o)
  return String(url).endsWith('/channels/1/messages') ? new Response(JSON.stringify({ id: `m${++criadas}` })) : r
}
async function progresso(resto) {
  const fim = []
  await worker.fetch(new Request(`https://bot/host?nome=mac&rodando=0&casa=2&${resto}`, { headers: { authorization: 'Bearer x' } }), env, { waitUntil: (p) => fim.push(p) })
  await Promise.all(fim)
}
guarda.clear(); await pedeLigar('20', 2); assert.equal(JSON.parse(kv.get('abrindo')).id, 'm1')
await progresso('etapa=baixar&pct=40&feito=800&total=1843&falta=130')
assert.equal(edicoes[0][0], 'm1'); assert.match(edicoes[0][1], /40%\n`█{8}░{12}`\nBaixando o mundo: 800 MB de 1,8 GB\..* Faltam uns 3 minutos\.$/)
await progresso('etapa=mods&pct=999&falta=20'); assert.match(edicoes[1][1], /100%.*\n`█{20}`\n.*menos de 1 minuto/)
await progresso('etapa=constructor&pct=1'); await progresso('etapa=@everyone&pct=1'); assert.equal(edicoes.length, 2)
await progresso('etapa=pronto&pct=100'); await progresso('etapa=pronto&pct=100')
assert.deepEqual(edicoes.slice(2), [['m1', 'Servidor aberto.']]); assert.equal(kv.has('abrindo'), false)
limpa(); await progresso('etapa=preparar&pct=x'); assert.equal(canal.length, 1); assert.match(canal[0].content, /abrindo: 0%/); assert.equal(canal[0].flags, 4096)
await progresso('etapa=erro&pct=0'); assert.match(edicoes.at(-1)[1], /nao abriu/); assert.equal(privado.length, 1)
// Host que sumiu: depois de 30 min o agendamento encerra a mensagem, como aberto ou como falha.
for (const [codigo, fim] of [[530, /nao abriu/], [101, /^Servidor aberto\.$/]]) {
  limpa(); tunel = codigo; await progresso('etapa=baixar&pct=20'); const antes = edicoes.length
  await worker.scheduled({}, env); assert.equal(edicoes.length, antes)
  vence('abrindo', 1900); await worker.scheduled({}, env); await worker.scheduled({}, env)
  assert.equal(edicoes.length, antes + 1); assert.match(edicoes.at(-1)[1], fim)
}
console.log('ok: progresso')
