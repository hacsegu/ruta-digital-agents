# 🔗 Model Context Protocol (MCP) - Integraciones

**MCPs disponibles en tu ecosistema de IA**

---

## ¿Qué es MCP?

Model Context Protocol permite que Claude y otros LLMs se conecten a herramientas externas de forma segura.

```
Claude (Brain)
    ↓
MCP Server (Connector)
    ↓
Herramienta/Servicio (Tool)
```

---

## 📋 MCPs Implementados

### 1. **Filesystem MCP**
```
Propósito:    Leer/escribir archivos locales
Estado:       ✅ Activo
Uso:          Lee archivos de proyecto, escribe logs
Seguridad:    Solo en /proyectos/
```

**Ejemplo:**
```
Claude → MCP → Leer: ./proyectos/lista.json
Claude ← Contenido del archivo
```

---

### 2. **Database MCP**
```
Propósito:    Conectar SQLite/PostgreSQL
Estado:       ✅ Activo
Uso:          Queries a contactos, propiedades, historiales
Seguridad:    Read-only para datos sensibles
```

**Queries disponibles:**
```sql
SELECT * FROM propiedades WHERE precio > 200000
SELECT * FROM contactos WHERE segmento = 'tech'
SELECT * FROM emails_log WHERE fecha > '2026-06-01'
```

---

### 3. **Gmail MCP**
```
Propósito:    Enviar/recibir emails, buscar
Estado:       ✅ Activo
Uso:          Integración con Item 2 (Email Marketing)
Capacidades:
  • send_email
  • list_unread
  • search_emails
  • create_draft
```

**Permisos:**
```
gmail.send
gmail.compose
gmail.readonly
```

---

### 4. **Google Drive MCP**
```
Propósito:    Subir/descargar archivos
Estado:       ✅ Activo (configuración pendiente)
Uso:          Backup de propiedades, templates
Carpeta:      /Ruta Digital (shared)
```

---

### 5. **Slack MCP (Opcional)**
```
Propósito:    Notificaciones a canal
Estado:       ⚪ No configurado
Uso:          Alertas cuando Item 3 termina procesamiento
Potencial:    Integración futura
```

---

### 6. **Ollama MCP**
```
Propósito:    Conectar con LLM local
Estado:       ✅ Activo
URL:          http://localhost:11434
Modelos:      qwen:27b, mistral:7b
Latencia:     2-4 tok/seg
```

---

### 7. **Web Fetch MCP**
```
Propósito:    Scrapear info de web
Estado:       ✅ Activo
Uso:          Análisis de competencia, leads
Dominios permitidos: portalinmobiliario.cl, ...
```

---

### 8. **n8n MCP (Propuesto)**
```
Propósito:    Ejecutar workflows desde Claude
Estado:       🟡 En desarrollo
Ejemplo:      "Ejecuta el workflow de contenido social"
```

---

## 🔄 Flujo de Integración (Item 3)

```
Claude Code (Input)
    ↓
MCP: Database (Lee propiedades)
    ↓
MCP: Ollama (Genera descripción)
    ↓
MCP: Filesystem (Guarda PDF)
    ↓
MCP: Google Drive (Backup automático)
    ↓
Agente 1 ← Datos listos
Agente 2 ← Imágenes generadas
Agente 3 ← Video ensamblado
    ↓
MCP: Gmail (Notifica cliente)
    ↓
✅ Propiedades procesadas
```

---

## 🔐 Seguridad & Permisos

### Niveles de Acceso

```
🟢 Public:  Filesystem pública, APIs públicas
🟡 Internal: Database local, Google Drive
🔴 Private: Gmail, APIs con credenciales
```

### Configuración Actual

```json
{
  "mcp_permissions": {
    "filesystem": {
      "read": ["/proyectos", "/hoja de ruta"],
      "write": ["/outputs", "/logs"]
    },
    "database": {
      "read": "*",
      "write": "contactos, logs"
    },
    "gmail": {
      "send": "true",
      "read": "true",
      "delete": "false"
    },
    "google_drive": {
      "upload": true,
      "share": true
    }
  }
}
```

---

## 📊 Matriz de MCPs por Item

| MCP | Item 1 | Item 2 | Item 3 |
|-----|--------|--------|--------|
| Filesystem | ✅ | ✅ | ✅ |
| Database | ⚪ | ✅ | ✅ |
| Ollama | ✅ | ✅ | ✅ |
| Gmail | ⚪ | ✅ | ⚪ |
| Google Drive | ⚪ | ⚪ | ✅ |
| n8n | ✅ | ✅ | ✅ |

---

## 🚀 Próximos MCPs a Integrar

### 1. **Notion MCP**
```
Propósito:   Documentar casos en Notion
Estado:      Planeado
Valor:       Portal de knowledge base
```

### 2. **Figma MCP**
```
Propósito:   Exportar diseños automáticamente
Estado:      Planeado
Valor:       Automatizar branding
```

### 3. **Stripe MCP**
```
Propósito:   Procesar pagos de clientes
Estado:      Planeado (Monetización)
Valor:       Automatizar facturación
```

### 4. **CRM MCP** (HubSpot/Pipedrive)
```
Propósito:   Sincronizar leads
Estado:      Planeado
Valor:       Integración B2B
```

---

## 🔗 Configuración de MCPs

### Archivo: mcp_servers.json

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "node",
      "args": ["built-in"],
      "env": {}
    },
    "ollama": {
      "command": "curl",
      "args": ["http://localhost:11434"],
      "env": {
        "OLLAMA_URL": "http://localhost:11434"
      }
    },
    "gmail": {
      "command": "npx",
      "args": ["gmail-mcp"],
      "env": {
        "GOOGLE_CREDENTIALS": "/path/to/credentials.json"
      }
    }
  }
}
```

---

## 📚 Documentación de Uso

### Cómo usar Database MCP desde Claude Code

```python
# En Claude Code, simplemente:
# "Dame todas las propiedades de Vitacura"

# Internamente hace:
database_mcp.query(
    "SELECT * FROM propiedades WHERE ubicacion = 'Vitacura'"
)
```

### Cómo usar Ollama MCP

```python
ollama_mcp.generate(
    model="qwen:27b",
    prompt="Describe esta propiedad...",
    max_tokens=500
)
```

---

## ⚡ Beneficios de MCP

1. **Seguridad:** Permisos granulares
2. **Escalabilidad:** Agregar tools sin modificar código
3. **Compatibilidad:** Funciona con cualquier LLM
4. **Mantenibilidad:** Centralizado y versionado

---

## 🔧 Troubleshooting MCPs

### "Connection refused"
```
Solución: Verifica que Ollama esté corriendo
ollama serve
```

### "Permission denied"
```
Solución: Revisa permisos en config
Ensure: mcp_permissions.filesystem.write
```

### "Timeout"
```
Solución: Aumenta timeout en config
timeout: 30000 (ms)
```

---

## 📈 Performance MCPs

| MCP | Latencia | Throughput | Estado |
|-----|----------|-----------|--------|
| Filesystem | <100ms | Alto | ✅ |
| Database | 50-200ms | Medio | ✅ |
| Ollama | 2-5s | Bajo | ✅ |
| Gmail | 500-1000ms | Bajo | ✅ |
| Google Drive | 1-3s | Bajo | ✅ |

---

## 🎯 Meta: Full Automation

```
Meta 2026-12:
  ✅ MCPs conectados: 8/10
  ✅ Automatización: 90%
  ✅ Tiempo manual: <5% por item
```

---

**Última actualización:** 14 de junio de 2026  
**Versión:** 1.0.0  
**Mantenedor:** Félix (@hacsegu)
