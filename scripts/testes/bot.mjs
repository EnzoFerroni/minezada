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
assert.deepEqual(avisos, ['Servidor aberto (mac), podem entrar.'])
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
console.log('ok')
