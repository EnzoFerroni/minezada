// Bot de mentira dos testes do minezada.sh e do minezada.ps1: o worker.js de verdade com o KV na memoria.
// node scripts/testes/bot-pecas.mjs <pasta para porta, pedidos e gravado>
import { createServer } from 'node:http'
import { appendFileSync, writeFileSync } from 'node:fs'
import bot from '../../bot/worker.js'
const pasta = process.argv[2]
const env = { BOT: { get: async () => null, put: async (k, v) => appendFileSync(`${pasta}/gravado`, `${k} ${v}\n`), list: async () => ({ keys: [] }) } }
createServer(async (q, s) => {
  let body = ''
  for await (const p of q) body += p
  appendFileSync(`${pasta}/pedidos`, `${q.url}\n`)
  if (q.url === '/preso') return
  if (q.url === '/portal') return s.writeHead(200).end('<html>')
  const r = await bot.fetch(new Request(`http://bot${q.url}`, { method: 'POST', body, headers: { 'content-length': q.headers['content-length'] } }), env, {})
  s.writeHead(r.status).end()
}).listen(0, '127.0.0.1', function () { writeFileSync(`${pasta}/porta`, `${this.address().port}\n`) })
