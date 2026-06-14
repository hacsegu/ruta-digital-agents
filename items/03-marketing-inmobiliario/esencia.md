# 03 - Sistema Integrado de Marketing Inmobiliario

**Automatización completa de marketing para inmobiliarias: PDFs, imágenes y videos profesionales en minutos**

---

## ⚡ Quick Start (30 minutos)

_De datos de propiedad a carpeta lista para publicar_

### Paso 1: Ingresa datos (2 min)
```json
{
  "propiedad": {
    "tipo": "apartamento",
    "precio": "$250.000",
    "ubicacion": "Las Condes, Santiago",
    "dormitorios": 3,
    "bathrooms": 2,
    "m2": 120,
    "caracteristicas": ["terraza", "piscina", "gym"],
    "imagenes": ["foto1.jpg", "foto2.jpg"]
  }
}
```

### Paso 2: Ejecuta el pipeline (5 min)
```bash
./run.sh propiedad.json
```

### Paso 3: Recibe los outputs (1 min)
```
outputs/
├── ficha_tecnica.pdf ✅
├── instagram_post.png ✅
├── facebook_banner.png ✅
├── video_promocional.mp4 ✅
└── tour_virtual.html ✅
```

**Resultado esperado:**
- ✅ Ficha técnica profesional en PDF
- ✅ 3-4 imágenes optimizadas para redes
- ✅ Video de 30-60 segundos listo para publicar
- ✅ $0 costo vs $1,500 freelancer

---

## 📊 Información General

| Aspecto | Detalle |
|---------|---------|
| **Dificultad** | 🔴 Alta |
| **Tiempo de réplica** | 30 minutos |
| **Costo** | $0 (local) |
| **Privacidad** | 100% local |
| **Escalabilidad** | Excelente (100+ propiedades) |
| **ROI** | $1,500 USD por propiedad |

---

## 🏗️ Arquitectura del Sistema

### 3 Agentes Integrados

#### **Agente 1: Ficha Técnica en PDF**
```
Input: Datos propiedad
  ↓
[Ollama] Genera descripción profesional
  ↓
[Template] Formatea a PDF con logo
  ↓
Output: ficha_tecnica.pdf
```

**Stack:**
- Ollama + Qwen 27B (generador texto)
- ReportLab o LibreOffice (PDF generation)
- Jinja2 (templates)

**Output:** PDF de 1-2 páginas con:
- Fotos profesionales
- Descripción detallada
- Características destacadas
- Precio y ubicación
- Contacto

---

#### **Agente 2: Imágenes para Redes Sociales**
```
Input: Fotos de propiedad + datos
  ↓
[IA Generativa] Crea renders/enhancers
  ↓
[Template] Agrega overlay (precio, ubicación)
  ↓
[Optimizer] Redimensiona para cada red
  ↓
Output: instagram.png, facebook.png, tiktok.mp4
```

**Stack:**
- Stable Diffusion local (rendering/enhancement)
- Pillow/OpenCV (image processing)
- FFmpeg (video clips)

**Outputs:**
- Instagram 1080x1350px
- Facebook 1200x628px
- TikTok vertical 1080x1920px
- LinkedIn 1200x627px

---

#### **Agente 3: Video Promocional**
```
Input: Secuencia de fotos + musica + textos
  ↓
[Ollama] Genera guión/narración
  ↓
[Editor] Ensambla fotos con transiciones
  ↓
[Efectos] Agrega música, textos, zooms
  ↓
Output: video_promocional.mp4 (30-60 seg)
```

**Stack:**
- MoviePy o FFmpeg (video assembly)
- Pyttsx3 (text-to-speech para narración)
- Music library (musica libre)

**Output:** Video profesional con:
- Transiciones smooth
- Zoom en características
- Narración automática (opcional)
- Música de fondo
- Watermark/logo

---

### Flujo General del Sistema

```
┌─────────────────────────────────────────┐
│ INPUT: Datos de Propiedad               │
│ (JSON: precio, ubicación, fotos, etc)   │
└────────────────┬────────────────────────┘
                 ↓
         ┌───────────────┐
         │  Cloud Code   │
         │   (n8n/Make)  │
         └───────────────┘
          /       |        \
         ↙        ↓         ↘
    ┌──────────┐ ┌──────────┐ ┌──────────┐
    │ Agente 1 │ │ Agente 2 │ │ Agente 3 │
    │   PDF    │ │ Imágenes │ │  Video   │
    └────┬─────┘ └────┬─────┘ └────┬─────┘
         │            │             │
         ↓            ↓             ↓
    ficha.pdf    social.png   video.mp4
         │            │             │
         └────────────┴─────────────┘
                      ↓
         ┌──────────────────────────┐
         │  CARPETA FINAL LISTA     │
         │  Para publicar inmediato │
         └──────────────────────────┘
```

---

## 🔧 Stack Técnico Global

| Componente | Tecnología | Propósito |
|-----------|-----------|----------|
| **Orquestación** | n8n o Make | Coordinar 3 agentes |
| **LLM** | Ollama + Qwen 27B | Texto, descripciones |
| **Imagen** | Stable Diffusion local | Rendering, enhancement |
| **Video** | FFmpeg + MoviePy | Edición y ensamblaje |
| **PDF** | ReportLab | Generación de fichas |
| **Audio** | Pyttsx3 | Narración automática |
| **Storage** | Local JSON/SQLite | Base de propiedades |

---

## 📋 Requerimientos

- [x] n8n instalado
- [x] Ollama + Qwen 27B
- [x] Stable Diffusion (local o remota)
- [x] FFmpeg instalado
- [x] Python 3.9+ (para scripts)
- [x] 20GB almacenamiento libre (para modelos)
- [x] GPU recomendada (NVIDIA) para video

---

## 🚀 Instalación Paso a Paso

### Paso 1: Instalar dependencias Python
```bash
pip install moviepy pillow reportlab ffmpeg-python
```

### Paso 2: Descargar modelos IA
```bash
# Ollama
ollama pull qwen:27b

# Stable Diffusion (opcional, para enhancement)
# Usar local: ollama pull mistral
```

### Paso 3: Configurar .env
```bash
OLLAMA_URL=http://localhost:11434
OLLAMA_MODEL=qwen:27b
STABLE_DIFFUSION_URL=http://localhost:7860
FFMPEG_PATH=/usr/bin/ffmpeg
OUTPUT_FOLDER=./outputs
```

### Paso 4: Importar workflow en n8n
```bash
# workflow-marketing-inmobiliario.json
# → Copy in n8n
```

**Duración:** 15 minutos

---

## ⚙️ Configuración

### config.json
```json
{
  "sistema": {
    "nombre": "Marketing Inmobiliario",
    "version": "1.0.0"
  },
  "agente1_pdf": {
    "template": "templates/ficha_tecnica.html",
    "logo_path": "assets/logo.png",
    "formato": "A4",
    "paginas": 2
  },
  "agente2_imagenes": {
    "instagram": { "width": 1080, "height": 1350 },
    "facebook": { "width": 1200, "height": 628 },
    "tiktok": { "width": 1080, "height": 1920 },
    "linkedin": { "width": 1200, "height": 627 }
  },
  "agente3_video": {
    "duracion": "30-60",
    "musica_genero": "corporate",
    "narrador": "enabled",
    "transiciones": "smooth",
    "fps": 30
  },
  "monetizacion": {
    "precio_unitario": 150,
    "precio_lote": 1000,
    "suscripcion_mensual": 500
  }
}
```

---

## 📁 Estructura del Item

```
📁 03-marketing-inmobiliario/
├── 📄 esencia.md (este archivo)
├── 📄 arquitectura.md (detalles técnicos)
├── 📁 agentes/
│   ├── agente1_pdf/
│   │   ├── generator.py
│   │   └── template.html
│   ├── agente2_imagenes/
│   │   ├── image_generator.py
│   │   └── overlays/
│   └── agente3_video/
│       ├── video_generator.py
│       └── transitions/
├── 📁 templates/
│   ├── workflow-marketing-inmobiliario.json
│   └── config-template.json
├── 📁 scripts/
│   ├── setup.sh
│   ├── run.sh
│   ├── test.sh
│   └── clean.sh
└── 📁 ejemplos/
    ├── ejemplo-completo.md
    └── caso-real-departamento.md
```

---

## 🎯 Casos de Uso

### Caso 1: Inmobiliaria pequeña (5-10 propiedades/mes)
- **Problema:** Cada propiedad requiere 15+ horas de trabajo
- **Solución:** El sistema genera todo en 30 minutos
- **Resultado:** 10 propiedades/mes → publicación inmediata
- **Ahorro:** 150 horas/mes = $7,500 USD/mes

### Caso 2: Portal inmobiliario grande (100+ propiedades)
- **Problema:** Inconsistencia en calidad de material
- **Solución:** Template estándar, contenido consistente
- **Resultado:** 100 propiedades con mismo nivel calidad
- **ROI:** $1,500 USD por propiedad = $150,000 USD

### Caso 3: Empresa constructora
- **Problema:** Venden 20 departamentos, necesitan marketing diferente para cada uno
- **Solución:** Sistema personaliza por ubicación, tamaño, precio
- **Resultado:** Campañas únicas + 40% más conversiones
- **Monetización:** $3,000 USD por proyecto

---

## 📊 Resultados Esperados

| Métrica | Manual | Automatizado |
|---------|--------|--------------|
| Tiempo por propiedad | 15h | 30 min |
| Costo freelancer | $1,500 | $0 |
| Propiedades/mes | 5 | 50+ |
| Consistencia | Variable | 100% |
| ROI | -$7,500/mes | +$7,500/mes |

---

## 🔧 Troubleshooting

### Problema: "Video too slow on Intel N100"
```
Video processing toma más de 10 min
```
**Solución:**
- Reduce video resolution: 1080p → 720p
- Usa GPU si está disponible
- Procesa videos en batch (off-peak hours)

### Problema: "Stable Diffusion memory error"
```
CUDA out of memory
```
**Solución:**
```json
{
  "video_quality": "medium",
  "batch_size": 1,
  "memory_optimization": true
}
```

### Problema: "PDF fonts not embedding"
```
PDF se ve distinto en diferentes viewers
```
**Solución:**
- Usar ReportLab con fonts embebidas
- Validar con PDF/A standard

---

## 📚 Recursos Relacionados

- [01 - Agente de Contenido Social](../01-agente-contenido-social/)
- [02 - Email Marketing](../02-email-marketing/)
- [FFmpeg Documentation](https://ffmpeg.org/)
- [MoviePy Guide](https://zulko.github.io/moviepy/)
- [ReportLab Docs](https://www.reportlab.com/)

---

## 🔄 Próximas Mejoras

- [ ] Tours virtuales 360°
- [ ] Publicación automática en portales
- [ ] Integración con CRM
- [ ] A/B testing de descripciones
- [ ] Análisis de competencia (pricing)
- [ ] Integración con MLS/SII

---

## 💰 Monetización

### Modelo 1: Venta única
- **Precio:** $3,000 USD
- **Target:** Inmobiliarias pequeñas (1-10 personas)
- **Frecuencia:** 5-10 propiedades/mes

### Modelo 2: Suscripción
- **Precio:** $500 USD/mes
- **Incluye:** Hasta 30 propiedades/mes
- **Target:** Inmobiliarias medianas (10-50 personas)

### Modelo 3: Por propiedad
- **Precio:** $150 USD/propiedad
- **Target:** Portales inmobiliarios grandes
- **Volumen:** 100+ propiedades

**Proyección:** 10 clientes × $500/mes = $5,000 USD/mes

---

## 📝 Información del Item

| Aspecto | Valor |
|---------|-------|
| **Creado** | 14 de junio de 2026 |
| **Última actualización** | 14 de junio de 2026 |
| **Versión** | 1.0.0 |
| **Mantenedor** | Félix (@hacsegu) |
| **Estado** | 🟡 En desarrollo |
| **Complejidad** | Alta (3 agentes integrados) |
| **ROI Potencial** | $150,000+ USD/año |

---

## 💡 Tips Pro

1. **Template reutilizable:** Crea templates base, personaliza por cliente
2. **Batch processing:** Procesa múltiples propiedades en paralelo
3. **Quality control:** Validar outputs antes de entregar
4. **Upsell services:** Video 4K, tour 360°, publicación automática
5. **White-label:** Vende con branding del cliente

---

**¿Necesitas ayuda?** Contacta: contacto@rutadigital.cl
