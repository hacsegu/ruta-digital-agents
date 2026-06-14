# 🔧 Stack Técnico Global - Ruta Digital

**Infraestructura local y herramientas de Félix**

---

## 💻 Hardware Base

### PC Mini - Especificaciones
```
CPU:        Intel N100
RAM:        16GB DDR5
Storage:    1TB SSD NVMe
GPU:        Intel Iris Graphics (integrada)
Conexión:   WiFi 6E
OS:         Windows 11 Home
```

### Consideraciones
- ✅ Suficiente para Ollama + modelos hasta 27B
- ✅ Bueno para n8n + workflows ligeros
- ⚠️ Video processing puede ser lento (8-10 min)
- ⚠️ Sin GPU dedicada (no ideal para Stable Diffusion)

---

## 🤖 LLM & IA

### Ollama (Local LLM Runtime)
```
Versión:       Latest
URL:           http://localhost:11434
Modelos:
  • qwen:27b       (Producción - recomendado)
  • mistral:7b     (Rápido, bueno para RAG)
  • llama2:13b     (Alternativa)
Memoria:       ~20GB (Qwen)
Velocidad:     2-4 tokens/segundo
```

**Instalación:**
```bash
# Windows
choco install ollama
ollama serve

# Descargar modelo
ollama pull qwen:27b
```

---

### Stable Diffusion (Imagen IA)
```
Instalación:   ComfyUI (recomendado)
URL:           http://localhost:8188
Modelos:
  • SD 1.5 (rápido)
  • SDXL (calidad)
Memory:        12GB (recomendado)
```

**Alternativas:**
- Invoke AI (más simple)
- WebUI (Automatic1111)

---

## ⚙️ Automatización

### n8n (Workflow Automation)
```
Versión:       Latest (Docker o standalone)
URL:           http://localhost:5678
BD:            SQLite (local)
Nodos:         500+
Integraciones: Gmail, Zapier, APIs custom
```

**Stack:**
- Node.js 18+
- Postgres (opcional, para producción)

**Instalación:**
```bash
npm install -g n8n
n8n start
```

---

### Make (Alternativa a n8n)
```
- Cloud-based
- Para workflows más complejos
- Mejor para integraciones externas
```

---

## 📧 Email & Integración

### Gmail + SMTP
```
Puerto:        587 (TLS)
Auth:          App Passwords (2FA requerido)
Rate limit:    100 emails/minute
```

### SendGrid (Alternativa)
```
- Para volúmenes altos
- Deliverability mejorado
- Tracking avanzado
```

---

## 📊 Bases de Datos

### SQLite (Actual)
```
Archivo:       ./data/ruta-digital.db
Ventajas:      Local, sin configuración
Limitaciones:  No ideal para concurrencia
```

### CouchDB (Usado en n8n)
```
URL:           http://localhost:5984
Ventajas:      JSON nativo, replicación
Uso:           Logs, históricos
```

### PostgreSQL (Futuro)
```
Para cuando escales:
- Multi-user support
- Better performance
- Backup automático
```

---

## 🎨 Multimedia

### FFmpeg
```
Versión:       Latest
Usos:
  • Video encoding/decoding
  • Format conversion
  • Thumbnail generation
Instalación:   choco install ffmpeg
```

### ImageMagick
```
Para procesamiento de imágenes
Instalación:   choco install imagemagick
```

### MoviePy (Python)
```
pip install moviepy
Para automatizar edición de video
```

---

## 🐍 Python Stack

### Versión
```
Python:        3.9 o 3.10
Gestor:        pip
Entorno:       venv o poetry
```

### Librerías Críticas
```
moviepy        - Video automation
pillow         - Image processing
reportlab      - PDF generation
requests       - HTTP client
pyttsx3        - Text-to-speech
opencv-python  - Computer vision
ollama         - LLM integration
```

**Instalación:**
```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

---

## 🌐 APIs & Integraciones

### Redes Sociales
```
Instagram:     Graph API v17.0
TikTok:        Open API v1
LinkedIn:      API v2
Facebook:      Graph API v17.0
Twitter/X:     API v2 (opcional)
```

### Email
```
Gmail:         SMTP + Gmail API
Mailgun:       SMTP (alternativa)
SendGrid:      SMTP (volúmenes altos)
```

### Almacenamiento
```
Google Drive:  API para archivos
OneDrive:      API (opcional)
Local:         /outputs y /data
```

---

## 🔐 Seguridad

### .env (Nunca en Git)
```
OLLAMA_URL=http://localhost:11434
GMAIL_TOKEN=xxxx xxxx xxxx xxxx
API_KEYS=xxxxx
DATABASE_URL=xxxxx
```

### Backup
```
Diario:        Automatizado via n8n
Destino:       Google Drive / OneDrive
Retención:     30 días
```

---

## 📦 Herramientas Auxiliares

### Visual Studio Code
```
Extensiones:
  • Python
  • REST Client
  • JSON Tools
  • Git Graph
```

### Git
```
Versión:       2.54.0+
Uso:           Versionado de código
Repo:          GitHub @hacsegu
```

### Terminal/Shell
```
PowerShell:    Windows 11 (default)
WSL2:          Opcional, para scripts bash
bash:          Disponible via Git Bash
```

---

## 🚀 Stack Resumido por Item

### Item 1 (Contenido Social)
```
Ollama + n8n + APIs (Instagram, TikTok, LinkedIn)
```

### Item 2 (Email Marketing)
```
Ollama + n8n + Gmail API + SQLite
```

### Item 3 (Marketing Inmobiliario)
```
Ollama + ReportLab + Stable Diffusion + FFmpeg + MoviePy
```

---

## ⚡ Performance Esperado

### CPU Intel N100
```
Ollama inference:    2-4 tok/seg (Qwen 27B)
n8n workflows:       <1 segundo
PDF generation:      2-3 segundos
Image processing:    5-8 segundos
Video assembly:      20-40 segundos
Email sending:       <1 segundo
```

---

## 🔄 Instalación Completa (Primera vez)

```bash
# 1. Ollama
choco install ollama
ollama serve &
ollama pull qwen:27b

# 2. Node.js
choco install nodejs

# 3. n8n
npm install -g n8n
n8n start &

# 4. Python + Dependencias
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# 5. FFmpeg
choco install ffmpeg

# 6. Git Clone
git clone https://github.com/hacsegu/ruta-digital-web
cd ruta-digital-web
```

**Tiempo total:** 45 minutos (primera vez)

---

## 📋 Checklist de Setup

- [x] Ollama corriendo
- [x] n8n accesible
- [x] Python configurado
- [x] FFmpeg disponible
- [x] APIs configuradas
- [x] Backups automáticos

---

## 🔗 Recursos Útiles

- [Ollama Docs](https://ollama.ai)
- [n8n Documentation](https://docs.n8n.io)
- [FFmpeg Wiki](https://ffmpeg.org/wiki)
- [Python Docs](https://docs.python.org/3)

---

**Última actualización:** 14 de junio de 2026  
**Versión:** 1.0.0  
**Mantenedor:** Félix (@hacsegu)
