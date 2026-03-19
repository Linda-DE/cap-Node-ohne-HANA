const cds = require('@sap/cds')
const fs = require('fs')
const path = require('path')

// In production, CDS auto-deploy may fail for draft-enabled entities.
// Manually deploy schema.sql as a fallback.
if (process.env.NODE_ENV === 'production') {
  cds.once('served', async () => {
    const db = cds.db
    if (!db) return
    const schemaFile = path.join(__dirname, 'schema.sql')
    if (!fs.existsSync(schemaFile)) return
    try {
      let sql = fs.readFileSync(schemaFile, 'utf8')
      sql = sql.replace(/CREATE TABLE /gi, 'CREATE TABLE IF NOT EXISTS ')
      sql = sql.replace(/CREATE VIEW /gi, 'CREATE VIEW IF NOT EXISTS ')
      const stmts = sql.split(';').map(s => s.trim()).filter(Boolean)
      for (const stmt of stmts) {
        await db.run(stmt)
      }
      console.log('[server.js] Manual schema deployment completed')
    } catch (e) {
      console.error('[server.js] Schema deployment failed:', e.message)
    }
  })
}

module.exports = cds.server
