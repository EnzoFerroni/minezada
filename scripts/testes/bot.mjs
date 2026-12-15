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
console.log('ok')
