# 🚀 Setup Global - Primera Instalación

**Guía paso a paso para instalar todo el ecosistema Ruta Digital**

---

## ⏱️ Tiempo Total

```
Ollama + modelos:      30 minutos
Node.js + n8n:         15 minutos
Python + dependencias: 10 minutos
APIs (configuración):  20 minutos
Backup automático:     5 minutos
─────────────────────
Total:                 ~80 minutos (1h 20min)
```

---

## 📋 Prerequisitos

- [x] Windows 11 (o Windows 10 21H2+)
- [x] 16GB RAM disponible
- [x] 50GB almacenamiento libre
- [x] Conexión internet (estable)
- [x] Cuenta Google (para APIs)
- [x] Cuenta GitHub (@hacsegu)

---

## 🔴 FASE 1: Ollama (LLM Local)

### Paso 1.1: Descargar Ollama
```
URL:  https://ollama.ai
Versión: Latest
Tamaño: ~200MB
```

### Paso 1.2: Instalar
```powershell
# Windows: Doble click en ollama-setup.exe
# Sigue el asistente de instalación
```

### Paso 1.3: Verificar instalación
```powershell
ollama --version
# Debería mostrar: ollama version X.X.X
```

### Paso 1.4: Descargar modelo Qwen 27B
```powershell
# Abre terminal
ollama pull qwen:27b

# Espera 15-20 minutos (según velocidad internet)
# ~20GB descargados
```

### Paso 1.5: Verificar modelo
```powershell
ollama list
# Debería listar: qwen:27b  20GB
```

### Paso 1.6: Iniciar servicio
```powershell
ollama serve

# Abre otra terminal para siguiente paso
# Ollama corre en: http://localhost:11434
```

**Status:** ✅ Ollama listo

---

## 🟡 FASE 2: Node.js + n8n

### Paso 2.1: Instalar Node.js
```powershell
# Opción A: Usando Chocolatey
choco install nodejs --version=18.16.0

# Opción B: Descargar
# URL: https://nodejs.org (LTS)
# Instala normalmente
```

### Paso 2.2: Verificar Node
```powershell
node --version  # v18.x.x
npm --version   # 9.x.x
```

### Paso 2.3: Instalar n8n
```powershell
npm install -g n8n
```

### Paso 2.4: Crear carpeta de datos
```powershell
mkdir C:\Users\Acer\.n8n
```

### Paso 2.5: Iniciar n8n
```powershell
n8n start

# Accede a: http://localhost:5678
# Usa email: contacto@rutadigital.cl
```

**Status:** ✅ n8n listo

---

## 🟡 FASE 3: Python + Dependencias

### Paso 3.1: Verificar Python
```powershell
python --version  # Debería ser 3.9+
```

### Paso 3.2: Crear entorno virtual
```powershell
cd C:\Users\Acer\Proyectos\ruta-digital-web

python -m venv venv

# Activar entorno
.\venv\Scripts\Activate.ps1
```

### Paso 3.3: Instalar dependencias
```powershell
pip install --upgrade pip

pip install \
  moviepy \
  pillow \
  reportlab \
  pyttsx3 \
  opencv-python \
  requests \
  ollama \
  python-dotenv
```

### Paso 3.4: Verificar instalación
```powershell
python -c "import moviepy; print(moviepy.__version__)"
```

**Status:** ✅ Python listo

---

## 🟠 FASE 4: Configurar APIs

### 4.1: Gmail (Email Marketing)

**Paso 1: Habilitar 2FA en Google**
```
1. Ve a: https://myaccount.google.com/security
2. Busca: "Verificación en 2 pasos"
3. Habilita si aún no está activo
```

**Paso 2: Generar App Password**
```
1. Ve a: https://myaccount.google.com/apppasswords
2. Selecciona: Mail y Windows
3. Copia el password (16 caracteres)
4. Guarda en .env: GMAIL_PASSWORD=xxxx xxxx xxxx xxxx
```

### 4.2: Instagram API

**Paso 1: Crear app en Facebook**
```
1. Ve a: https://developers.facebook.com
2. "Mis aplicaciones" → "Crear aplicación"
3. Tipo: "Consumidor"
4. Nombre: "Ruta Digital Marketing"
```

**Paso 2: Obtener Token**
```
1. En la app → "Instagram Graph API"
2. "Herramientas" → "Explorador de API Graph"
3. Genera token de larga duración
4. Guarda en .env: INSTAGRAM_TOKEN=...
```

### 4.3: TikTok API

**Requisitos:** Cuenta Business en TikTok

```
1. Ve a: https://developers.tiktok.com
2. Solicita acceso (2-3 días)
3. Crea app → Obtén credenciales
4. Guarda en .env
```

### 4.4: LinkedIn API

```
1. Ve a: https://www.linkedin.com/developers
2. "Mis aplicaciones" → Crear
3. Autoriza → Obtén credenciales
4. Guarda en .env
```

**Status:** ✅ APIs configuradas

---

## 🟠 FASE 5: Configurar .env

### Archivo: `.env` (en raíz del proyecto)

```bash
# ════════════════════════════════════
# OLLAMA
# ════════════════════════════════════
OLLAMA_URL=http://localhost:11434
OLLAMA_MODEL=qwen:27b

# ════════════════════════════════════
# GMAIL
# ════════════════════════════════════
GMAIL_EMAIL=tu_email@gmail.com
GMAIL_PASSWORD=xxxx xxxx xxxx xxxx

# ════════════════════════════════════
# INSTAGRAM
# ════════════════════════════════════
INSTAGRAM_TOKEN=tu_token_aqui
INSTAGRAM_BUSINESS_ACCOUNT_ID=123456

# ════════════════════════════════════
# TIKTOK
# ════════════════════════════════════
TIKTOK_TOKEN=tu_token_aqui
TIKTOK_CLIENT_ID=xxx

# ════════════════════════════════════
# LINKEDIN
# ════════════════════════════════════
LINKEDIN_TOKEN=tu_token_aqui

# ════════════════════════════════════
# GENERAL
# ════════════════════════════════════
TIMEZONE=America/Santiago
LOG_LEVEL=info
OUTPUT_FOLDER=./outputs
FFMPEG_PATH=/usr/bin/ffmpeg (o tu ruta en Windows)
```

**⚠️ IMPORTANTE:** Nunca commits `.env` a Git

---

## 🟢 FASE 6: Verificar Todo

### Paso 6.1: Verificar Ollama
```powershell
# En terminal aparte
curl http://localhost:11434/api/tags

# Debería responder con lista de modelos
```

### Paso 6.2: Verificar n8n
```powershell
# En navegador
http://localhost:5678

# Debería cargar interfaz de n8n
```

### Paso 6.3: Verificar APIs
```powershell
python -c "import requests; print(requests.get('http://localhost:11434/api/tags').status_code)"
# Debería devolver: 200
```

### Paso 6.4: Test Items
```powershell
# Ir a: Proyectos/ruta-digital-web/items/01-agente-contenido-social/

# Ejecutar:
./scripts/test.sh

# Debería pasar todos los tests
```

---

## 🔧 Troubleshooting

### "Ollama no responde"
```
❌ Error: Connection refused at localhost:11434

✅ Solución:
   • Verifica que ollama serve esté corriendo
   • Abre nueva terminal si necesario
   • ollama serve
```

### "n8n no carga"
```
❌ Error: localhost:5678 no responde

✅ Solución:
   • Mata proceso: taskkill /F /IM node.exe
   • Reinicia: n8n start
```

### "Python módulos no encontrados"
```
❌ Error: ModuleNotFoundError: No module named 'moviepy'

✅ Solución:
   • Verifica estar en venv: .\venv\Scripts\Activate.ps1
   • Reinstala: pip install moviepy
```

### "Gmail Auth falla"
```
❌ Error: 535 5.7.8 Username and password not accepted

✅ Solución:
   • Verifica 2FA activo
   • Regenera App Password
   • Copia exactamente (sin espacios extras)
```

---

## 📋 Checklist de Setup

- [ ] Ollama instalado y corriendo
- [ ] Modelo Qwen 27B descargado
- [ ] Node.js + n8n instalado
- [ ] Python + dependencias instalado
- [ ] .env configurado
- [ ] Gmail App Password generado
- [ ] Instagram token configurado
- [ ] TikTok token configurado
- [ ] LinkedIn token configurado
- [ ] Todos los tests pasando
- [ ] Backup automático activado

---

## 🎬 Comenzar a Usar

### Item 1: Contenido Social
```powershell
cd Proyectos/ruta-digital-web/items/01-agente-contenido-social
./run.sh
```

### Item 2: Email Marketing
```powershell
cd Proyectos/ruta-digital-web/items/02-email-marketing
./run.sh
```

### Item 3: Marketing Inmobiliario
```powershell
cd Proyectos/ruta-digital-web/items/03-marketing-inmobiliario
./run.sh propiedad.json
```

---

## 🚀 Próximos Pasos

1. ✅ **Setup completado**
2. ⬜ Crear primer workflow en n8n
3. ⬜ Procesar primera propiedad (Item 3)
4. ⬜ Publicar en GitHub
5. ⬜ Deploy en Cloudflare Pages

---

## 📞 Soporte

Si algo no funciona:
1. Revisa error en logs
2. Consulta Troubleshooting arriba
3. Contacta: contacto@rutadigital.cl

---

**Última actualización:** 14 de junio de 2026  
**Versión:** 1.0.0
