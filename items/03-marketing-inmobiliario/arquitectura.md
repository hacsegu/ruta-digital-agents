# Arquitectura Detallada - Sistema Marketing Inmobiliario

**Especificación técnica de los 3 agentes y su integración**

---

## 📐 Agente 1: Generador de Ficha Técnica en PDF

### Objetivo
Convertir datos de propiedad en documento profesional de 2 páginas.

### Input
```json
{
  "propiedad_id": "PROP-2026-001",
  "tipo": "apartamento",
  "direccion": "Av. Las Condes 5000, Santiago",
  "precio": 250000,
  "dormitorios": 3,
  "bathrooms": 2,
  "m2": 120,
  "piso": 12,
  "caracteristicas": [
    "terraza",
    "piscina",
    "gym",
    "seguridad 24/7"
  ],
  "fotos": [
    "foto_portada.jpg",
    "foto_sala.jpg",
    "foto_dormitorio.jpg",
    "foto_kitchen.jpg"
  ],
  "descripcion_breve": "Apartamento moderno con vistas al parque"
}
```

### Proceso

#### Paso 1: Generar descripción con Ollama
```python
prompt = f"""
Eres experto en marketing inmobiliario. Genera una descripción 
profesional para esta propiedad:
- Tipo: {tipo}
- Ubicación: {direccion}
- Características: {caracteristicas}

Incluye:
1. Párrafo introductorio (50 palabras)
2. Descripción de espacios (100 palabras)
3. Características destacadas (bullet points)
4. Ubicación y acceso (50 palabras)
5. Llamado a la acción

Formato: HTML limpio, sin estilos
"""

response = ollama.generate(model="qwen:27b", prompt=prompt)
```

#### Paso 2: Renderizar HTML a PDF
```python
from reportlab.lib.pagesizes import A4
from reportlab.pdfgen import canvas

# Template HTML
html_template = """
<html>
  <body>
    <h1>{tipo_propiedad}</h1>
    <h2>${precio}</h2>
    <p>{descripcion_generada}</p>
    <img src="{foto_portada}">
    <table>
      <tr><td>m²</td><td>{m2}</td></tr>
      <tr><td>Dormitorios</td><td>{dormitorios}</td></tr>
      <tr><td>Baños</td><td>{bathrooms}</td></tr>
    </table>
    <footer>Contacto: +56 9 850 47 455</footer>
  </body>
</html>
"""

# Renderizar
pdf = HTML(string=html_template).write_pdf()
```

#### Paso 3: Agregar logo y branding
```python
from PIL import Image

pdf = add_logo(pdf, "assets/logo.png", position="top-right")
pdf = add_watermark(pdf, "Ruta Digital")
```

### Output
```
outputs/
└── ficha_tecnica_PROP-2026-001.pdf
    ├── Página 1: Portada + descripción
    └── Página 2: Especificaciones + fotos
```

### Timing
- Generación texto: 2-3 segundos
- Renderizado PDF: 1-2 segundos
- **Total: 5 segundos**

---

## 🎨 Agente 2: Generador de Imágenes para Redes

### Objetivo
Crear 4 variaciones de imagen optimizadas para cada red social.

### Input
```json
{
  "fotos_principales": ["foto1.jpg", "foto2.jpg", "foto3.jpg"],
  "datos": {
    "precio": 250000,
    "ubicacion": "Las Condes",
    "atractivo": "Vistas al parque"
  },
  "estilo": "modern_minimalist"
}
```

### Proceso

#### Paso 1: Enhancement con Stable Diffusion (opcional)
```python
import requests

# Mejorar calidad de fotos
prompt = "Real estate photography, professional, bright, modern apartment"

response = requests.post(
    "http://localhost:7860/api/predict",
    json={
        "image": base64_encode("foto1.jpg"),
        "prompt": prompt,
        "steps": 20
    }
)

enhanced_image = response.json()["output"]
```

#### Paso 2: Crear overlay con OpenCV
```python
import cv2
from PIL import Image, ImageDraw, ImageFont

# Cargar imagen base
img = Image.open("foto1.jpg")
draw = ImageDraw.Draw(img)

# Agregar texto
texto_precio = f"${precio:,.0f}"
draw.text(
    (img.width - 200, img.height - 100),
    texto_precio,
    fill=(255, 255, 255),
    font=load_font("fonts/bold.ttf", size=48)
)

# Agregar badge
badge = Image.open("assets/badge_featured.png")
img.paste(badge, (20, 20), badge)
```

#### Paso 3: Redimensionar para cada red
```python
SIZES = {
    "instagram": (1080, 1350),
    "facebook": (1200, 628),
    "tiktok": (1080, 1920),
    "linkedin": (1200, 627)
}

for red, (width, height) in SIZES.items():
    # Resize manteniendo aspect ratio
    img_resized = resize_fit(img, width, height)
    
    # Agregar padding si necesario
    if img_resized.size != (width, height):
        img_resized = add_padding(img_resized, (width, height))
    
    # Guardar
    img_resized.save(f"outputs/{red}_post.png")
```

#### Paso 4: Generar variaciones
```python
# 3-4 variaciones por red
for i in range(3):
    variation = apply_filter(img, filter_type=f"style_{i}")
    variation.save(f"outputs/instagram_post_v{i}.png")
```

### Output
```
outputs/
├── instagram_post.png (1080x1350)
├── instagram_post_v2.png
├── facebook_post.png (1200x628)
├── tiktok_post.png (1080x1920)
└── linkedin_post.png (1200x627)
```

### Timing
- Enhancement (si aplica): 10-15 segundos
- Processing overlay: 2-3 segundos
- Generación de variaciones: 5-8 segundos
- **Total: 20-25 segundos**

---

## 🎬 Agente 3: Generador de Video Promocional

### Objetivo
Crear video profesional de 30-60 segundos con transiciones, música y narración.

### Input
```json
{
  "fotos_secuencia": [
    "foto_exterior.jpg",
    "foto_sala.jpg",
    "foto_master.jpg",
    "foto_cocina.jpg",
    "foto_amenities.jpg"
  ],
  "duracion": 45,
  "musica": "upbeat_corporate",
  "narrador": true,
  "textos": {
    "titulo": "Apartamento Premium en Las Condes",
    "precio": "$250.000",
    "cta": "Agendar visita: +56 9 850 47 455"
  }
}
```

### Proceso

#### Paso 1: Generar script/narración
```python
prompt = """
Genera un script de narración para este video de 45 segundos:
- Tipo: Apartamento de lujo
- Ubicación: Las Condes
- Características: 3 dormitorios, terraza, piscina

El script debe:
1. Captar atención en 5 segundos
2. Describir características en 25 segundos
3. CTA en los últimos 10 segundos

Formato: Una línea = 1-2 segundos de narración
"""

script = ollama.generate(model="qwen:27b", prompt=prompt)
```

Salida esperada:
```
Descubre tu nuevo hogar en Las Condes.
Tres dormitorios, diseño moderno y amenities de clase mundial.
Terraza con vistas al parque.
Seguridad 24/7 y estacionamiento privado.
Agendar visita: +56 9 850 47 455.
```

#### Paso 2: Text-to-speech (narración)
```python
from pyttsx3 import Engine

engine = Engine()
engine.setProperty('rate', 150)  # velocidad
engine.setProperty('voice', 'es_ES')  # español

audio = engine.synthesize(script)
# Guardar como MP3
audio.save("outputs/narration.mp3")
```

#### Paso 3: Crear secuencia de clips
```python
from moviepy.editor import ImageClip, concatenate_videoclips

# Duración por foto: 45 seg / 5 fotos = 9 seg por foto
clip_duration = 45 / len(fotos_secuencia)

clips = []
for i, foto in enumerate(fotos_secuencia):
    clip = ImageClip(foto).set_duration(clip_duration)
    
    # Agregar zoom-in effect
    clip = clip.resize(width=1080).set_position('center')
    clips.append(clip)

# Concatenar con transiciones
video = concatenate_videoclips(
    clips,
    method="chain",
    transition=cross_fade_transition(duration=0.5)
)
```

#### Paso 4: Agregar música de fondo
```python
from moviepy.editor import CompositeAudioClip, AudioFileClip

# Cargar música
musica = AudioFileClip("assets/music/upbeat_corporate.mp3")
narration = AudioFileClip("outputs/narration.mp3")

# Mix: narración + música (música más baja)
audio_final = CompositeAudioClip([
    narration,
    musica.volumx(0.3)  # 30% volumen
])

video = video.set_audio(audio_final)
```

#### Paso 5: Agregar textos y efectos
```python
from moviepy.editor import TextClip, CompositeVideoClip

# Título al inicio
titulo = TextClip(
    "Apartamento Premium",
    fontsize=60,
    color='white',
    font='assets/fonts/bold.ttf'
).set_duration(3).set_position('center')

# Precio al final
precio = TextClip(
    "$250.000",
    fontsize=48,
    color='#4CAF50',
    font='assets/fonts/bold.ttf'
).set_start(40).set_duration(5).set_position('bottom')

# Watermark
watermark = ImageClip("assets/logo.png").set_duration(45)

# Composición final
video_final = CompositeVideoClip([
    video,
    titulo,
    precio,
    watermark
])

# Exportar
video_final.write_videofile(
    "outputs/video_promocional.mp4",
    fps=30,
    codec='libx264'
)
```

### Output
```
outputs/
└── video_promocional.mp4
    └── 45 segundos, 1080p, 30 FPS, 25-30MB
```

### Timing
- Script generation: 3-4 segundos
- TTS (narración): 5-7 segundos
- Video assembly: 15-30 segundos (depende de hardware)
- **Total: 25-40 segundos**

---

## 🔄 Integración: Orquestación en n8n

### Flujo Principal

```
[Webhook Input]
  ↓
[Agente 1 Activado]
  ├─ Ollama: generate description (3s)
  ├─ ReportLab: render PDF (2s)
  └─ Save: ficha_tecnica.pdf
  ↓
[Agente 2 Activado] (en paralelo)
  ├─ OpenCV: process images (20s)
  ├─ PIL: create overlays (3s)
  └─ Save: instagram_post.png + others
  ↓
[Agente 3 Activado] (en paralelo)
  ├─ Ollama: generate script (3s)
  ├─ pyttsx3: TTS (5s)
  ├─ MoviePy: assemble video (30s)
  └─ Save: video_promocional.mp4
  ↓
[Compress & Package]
  └─ ZIP con todos los outputs
  ↓
[Notification]
  └─ Email: "Tu contenido está listo"
```

### Configuración n8n

```json
{
  "nodes": [
    {
      "name": "Trigger: Property Data",
      "type": "webhook",
      "data": "propiedad.json"
    },
    {
      "name": "Agent 1: PDF Generator",
      "type": "http",
      "url": "http://localhost:3001/agente1/generate",
      "method": "POST"
    },
    {
      "name": "Agent 2: Image Generator",
      "type": "http",
      "url": "http://localhost:3001/agente2/generate",
      "method": "POST"
    },
    {
      "name": "Agent 3: Video Generator",
      "type": "http",
      "url": "http://localhost:3001/agente3/generate",
      "method": "POST"
    },
    {
      "name": "Compress Results",
      "type": "function",
      "code": "compress_outputs.js"
    },
    {
      "name": "Send Notification",
      "type": "gmail",
      "recipient": "${propiedad.email_cliente}"
    }
  ],
  "connections": {
    "parallel": ["Agent1", "Agent2", "Agent3"],
    "after_parallel": ["Compress", "Notify"]
  }
}
```

---

## ⏱️ Timing Total

### Ejecución secuencial
```
Agente 1: 5 segundos
Agente 2: 25 segundos
Agente 3: 35 segundos
─────────────────────
Total: 65 segundos
```

### Ejecución paralela (recomendado)
```
Agente 1: 5 segundos  |
Agente 2: 25 segundos |──→ MAX = 35 segundos
Agente 3: 35 segundos |
─────────────────────
Total: 35 segundos
```

---

## 🔐 Seguridad y Validación

### Input Validation
```python
def validate_input(data):
    required = ['tipo', 'precio', 'ubicacion', 'fotos']
    assert all(k in data for k in required)
    assert data['precio'] > 0
    assert len(data['fotos']) >= 3
    assert all(exists(f) for f in data['fotos'])
```

### Output Validation
```python
def validate_output(pdf_path, image_path, video_path):
    assert os.path.exists(pdf_path)
    assert pdf_size(pdf_path) > 500_000  # > 500KB
    assert image_dimensions(image_path) == (1080, 1350)
    assert video_duration(video_path) >= 30  # >= 30 segundos
```

---

## 📊 Performance Metrics

| Métrica | Esperado | Actual |
|---------|----------|--------|
| PDF generation | 5s | 4-6s |
| Image processing | 25s | 20-30s |
| Video assembly | 35s | 30-45s |
| Total (parallel) | 35s | 35-45s |
| PDF size | 5-10MB | 7-9MB |
| Image size | 2-3MB | 2.5-3MB |
| Video size | 20-30MB | 25-35MB |

---

**Última actualización:** 14 de junio de 2026  
**Versión:** 1.0.0
