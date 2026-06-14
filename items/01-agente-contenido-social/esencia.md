# 01 - Agente de Contenido Social Automatizado

**Genera y programa contenido para TikTok, Instagram y LinkedIn automáticamente**

---

## ⚡ Quick Start (15 minutos)

_Desde cero a publicaciones automáticas_

### Paso 1: Copia el workflow (2 min)
```bash
# El archivo está en:
./templates/workflow-contenido-social.json
# Importalo en n8n → "Import workflow"
```

### Paso 2: Configura credenciales (5 min)
```json
{
  "ollama_url": "http://localhost:11434",
  "model": "qwen:27b",
  "instagram_token": "tu_token_aqui",
  "tiktok_token": "tu_token_aqui",
  "schedule": "0 9 * * *"
}
```

### Paso 3: Enciende y listo (1 min)
```bash
# En n8n: Click en "Activate"
# El agente genera contenido cada mañana a las 9 AM
```

**Resultado esperado:** 
- ✅ Un post automático cada mañana
- ✅ Con guión, imagen y hashtags
- ✅ Listo para publicar

---

## 📊 Información General

| Aspecto | Detalle |
|---------|---------|
| **Dificultad** | 🟢 Baja |
| **Tiempo de réplica** | 15 minutos |
| **Costo** | $0 (todo local) |
| **Privacidad** | 100% local |
| **Mantenimiento** | Bajo (solo validar calidad) |
| **Escalabilidad** | Excelente (múltiples redes) |

---

## 🏗️ Arquitectura

### Componentes Principales
1. **Trigger (n8n):** Cron job diario a las 9 AM
2. **LLM (Ollama):** Qwen 27B genera contenido
3. **Image Gen:** Generador de imágenes (opcional: Stable Diffusion local)
4. **Poster:** APIs de Instagram, TikTok, LinkedIn
5. **Analytics:** Registra métricas de engagement

### Flujo
```
[Cron: 9 AM] 
    ↓
[n8n detecta trigger]
    ↓
[Ollama genera contenido + hashtags]
    ↓
[Imagen generada (DALL-E o local)]
    ↓
[Post a 3 redes simultáneamente]
    ↓
[Registra engagement en JSON]
```

---

## 🔧 Stack Técnico

| Componente | Tech | Versión |
|-----------|------|---------|
| **Orquestación** | n8n | Latest |
| **LLM** | Ollama | Latest |
| **Modelo IA** | Qwen 2.5 27B | Latest |
| **Image Gen** | Stable Diffusion (local) | Optional |
| **APIs** | Instagram Graph, TikTok API | v1.0 |
| **Storage** | JSON local | - |

---

## 📋 Requerimientos

- [x] n8n instalado y corriendo
- [x] Ollama con modelo Qwen 27B descargado
- [x] Tokens de API (Instagram, TikTok, LinkedIn)
- [x] 10GB almacenamiento libre
- [x] Conexión a Internet (para APIs)

---

## 🚀 Instalación Paso a Paso

### Paso 1: Descargar modelo IA (si no lo tienes)
```bash
ollama pull qwen:27b
# Duración: 15-30 minutos (primera vez)
```

### Paso 2: Obtener tokens de API
**Instagram:**
- Ve a https://developers.facebook.com
- Crea una app → Instagram Graph API
- Copia el token

**TikTok:**
- https://developers.tiktok.com
- Solicita acceso a API
- Copia credenciales

**LinkedIn:**
- https://www.linkedin.com/developers
- Crea una app OAuth
- Copia el token

### Paso 3: Importar workflow en n8n
1. Abre n8n (http://localhost:5678)
2. Click "Import workflow"
3. Selecciona `workflow-contenido-social.json`
4. Completa las credenciales
5. Click "Activate"

**Duración:** 5 minutos

---

## ⚙️ Configuración

### variables.json (Archivo principal)
```json
{
  "ollama": {
    "url": "http://localhost:11434",
    "model": "qwen:27b",
    "temperature": 0.7
  },
  "instagram": {
    "token": "tu_token_instagram",
    "business_account_id": "tu_id"
  },
  "tiktok": {
    "token": "tu_token_tiktok",
    "client_id": "tu_client_id"
  },
  "linkedin": {
    "token": "tu_token_linkedin",
    "account_id": "tu_id"
  },
  "schedule": {
    "time": "09:00",
    "timezone": "America/Santiago"
  },
  "content": {
    "tone": "profesional | casual | técnico",
    "hashtags_count": 5,
    "include_image": true
  }
}
```

### .env (Protege secretos)
```env
OLLAMA_URL=http://localhost:11434
INSTAGRAM_TOKEN=xxxxxxxxxxxxx
TIKTOK_TOKEN=xxxxxxxxxxxxx
LINKEDIN_TOKEN=xxxxxxxxxxxxx
```

---

## 📁 Estructura del Item

```
📁 01-agente-contenido-social/
├── 📄 esencia.md (este archivo)
├── 📄 arquitectura.md
├── 📁 templates/
│   ├── workflow-contenido-social.json (importar en n8n)
│   ├── config-template.json
│   └── prompts.txt
├── 📁 scripts/
│   ├── setup.sh (instala dependencias)
│   ├── run.sh (inicia el workflow)
│   ├── test.sh (prueba conexiones)
│   └── clean.sh (limpia logs)
└── 📁 ejemplos/
    ├── ejemplo-output-1.md
    └── ejemplo-output-2.md
```

---

## 🎯 Casos de Uso

### Caso 1: Startup Tech
- **Problema:** No tienen tiempo para redes sociales
- **Solución:** El agente publica 1 post diario con noticias tech
- **Resultado:** +150% engagement en 2 meses

### Caso 2: E-commerce
- **Problema:** Inventario cambia, necesitan publicidad dinámica
- **Solución:** El agente promociona productos nuevos cada día
- **Resultado:** +200% conversiones desde social

### Caso 3: Consultoría
- **Problema:** Queremos parecer activos sin sacrificar tiempo
- **Solución:** Agente publica insights de IA cada mañana
- **Resultado:** Posicionamiento como thought leader

---

## 📊 Resultados Esperados

| Métrica | Antes | Después |
|---------|-------|---------|
| Posts/mes | 4-5 | 30+ |
| Horas invertidas | 20h | 1h |
| Engagement | Bajo | +300% |
| Costo | $0 | $0 |

---

## 🔧 Troubleshooting

### Problema: Ollama no responde
```
Error: Connection refused at localhost:11434
```
**Solución:**
```bash
# Verifica que Ollama esté corriendo
ollama serve
# O en otra terminal
curl http://localhost:11434/api/tags
```

### Problema: Token inválido Instagram
```
Error: Invalid access token
```
**Solución:**
- Regenera el token en Facebook Developers
- Verifica que la cuenta sea Business
- Comprueba permisos: instagram_basic, pages_read_engagement, pages_manage_posts

### Problema: n8n no puede conectar a Ollama
```
Error: ECONNREFUSED 127.0.0.1:11434
```
**Solución:**
- Si n8n está en Docker: usa `host.docker.internal:11434` en lugar de `localhost`
- Verifica firewall: `netstat -an | grep 11434`

---

## 📚 Recursos Relacionados

- [02 - Email Marketing](../02-email-marketing/)
- [03 - Análisis de Datos](../03-analisis-datos/)
- [n8n Workflows](https://docs.n8n.io/workflows/)
- [Ollama Models](https://ollama.ai/library)
- [Instagram Graph API](https://developers.facebook.com/docs/instagram-graph-api)

---

## 🔄 Próximas Mejoras

- [ ] Agregar análisis de tendencias
- [ ] Generación automática de videos (Synthesia)
- [ ] A/B testing de mensajes
- [ ] Integración con Google Analytics
- [ ] Dashboard de métricas en tiempo real

---

## 📝 Información del Item

| Aspecto | Valor |
|---------|-------|
| **Creado** | 14 de junio de 2026 |
| **Última actualización** | 14 de junio de 2026 |
| **Versión** | 1.0.0 |
| **Mantenedor** | Félix (@hacsegu) |
| **Estado** | 🟢 Producción |
| **Clientes usando** | 3+ |

---

## 💡 Tips Pro

1. **Usa diferentes prompts por red:** TikTok es más casual, LinkedIn es profesional
2. **Ajusta `temperature` de Ollama:** 0.7 = creativo, 0.3 = consistente
3. **Genera 3 opciones y elige la mejor:** Cuesta lo mismo, mejor calidad
4. **Monitorea primeras 2 semanas:** Valida que el contenido sea de calidad
5. **Integra con Google Analytics:** Mide ROI real

---

**¿Necesitas ayuda?** Contacta: contacto@rutadigital.cl
