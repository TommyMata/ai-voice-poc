# AI Voice Demo – Proof of Concept

SIP to WebSocket Streaming Audio Gateway con AI Agent

## 📋 Objetivo del Demo

Demostrar que una llamada telefónica real (SIP) puede ser contestada por un AI Agent que escucha, entiende y responde en tiempo real usando un gateway SIP → WebSocket (WSS).

## 🎯 Alcance del PoC

### ✅ Incluido
- Llamada telefónica entrante desde un softphone
- Conexión SIP al gateway
- Streaming de audio en tiempo real sobre WebSocket
- AI Agent con:
  - Speech-to-Text (STT)
  - Lógica conversacional básica
  - Text-to-Speech (TTS)
- Respuestas de voz naturales durante la llamada
- Flujo end-to-end funcional (en vivo)

### ❌ Fuera de Alcance (Fases Futuras)
- Transferencias a agentes humanos
- Manejo avanzado de DTMF
- Integración con CRM/bases de datos
- Detección de fraude
- SIPREC / grabación de llamadas
- Llamadas salientes
- Alta disponibilidad o escalado

## 🚀 Setup del Proyecto

### Prerrequisitos

- **Python 3.10+**
- **WSL2** (Ubuntu) si estás en Windows
- **Git**
- Acceso a un servidor SIP o softphone para pruebas

### 1. Clonar el Repositorio

```bash
git clone <URL_DEL_REPO>
cd ai-voice-poc
```

### 2. Crear y Activar el Entorno Virtual

```bash
python3 -m venv venv
source venv/bin/activate  # En Windows WSL/Linux
# venv\Scripts\activate   # En Windows CMD/PowerShell nativo
```

### 3. Instalar PJSUA2 (Dependencia Crítica)

PJSUA2 debe ser instalado manualmente ya que no está en PyPI.

#### Opción A: Instalar desde compilación (Recomendado para Ubuntu/WSL)

```bash
# Actualizar el sistema
sudo apt-get update

# Instalar dependencias de compilación
sudo apt-get install -y build-essential python3-dev \
    libssl-dev libopus-dev libspeex-dev libspeexdsp-dev \
    libasound2-dev portaudio19-dev

# Descargar PJSIP
cd /tmp
wget https://github.com/pjsip/pjproject/archive/refs/tags/2.14.1.tar.gz
tar -xzf 2.14.1.tar.gz
cd pjproject-2.14.1

# Configurar con Python bindings
./configure --enable-shared --with-python=/path/to/your/venv/bin/python
make dep
make

# Instalar Python bindings
cd pjsip-apps/src/python
make
make install

# Verificar instalación
python -c "import pjsua2; print('✓ PJSUA2 instalado correctamente')"
```

#### Opción B: Usar paquete precompilado (si está disponible)

Algunas distribuciones tienen paquetes precompilados:

```bash
# Ubuntu/Debian
sudo apt-get install python3-pjsua2

# Luego copiar a tu venv si es necesario
```

### 4. Instalar Dependencias de Python

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### 5. Verificar la Instalación

```bash
python test_pjsua2.py
```

Deberías ver:
```
✓ TODOS LOS TESTS COMPLETADOS EXITOSAMENTE
PJSUA2 está correctamente instalado y funcional.
```

## 📁 Estructura del Proyecto

```
ai-voice-poc/
├── src/                    # Código fuente principal
│   ├── gateway/           # Manejo de SIP y WebSocket
│   ├── ai_agent/          # Lógica del AI Agent
│   └── audio/             # Procesamiento de audio
├── config/                # Archivos de configuración
├── tests/                 # Tests
├── test_pjsua2.py        # Script de verificación de PJSUA2
├── requirements.txt       # Dependencias Python
├── .gitignore            # Archivos excluidos de Git
└── README.md             # Este archivo
```

## 🔧 Configuración

### Variables de Entorno

Crear un archivo `.env` en la raíz del proyecto:

```bash
# SIP Configuration
SIP_HOST=0.0.0.0
SIP_PORT=5060
SIP_DOMAIN=example.com

# WebSocket Configuration
WS_HOST=0.0.0.0
WS_PORT=8080

# AI Configuration (cuando se implemente)
# OPENAI_API_KEY=your_key_here
```

## 👥 Trabajo en Equipo

### Para cada desarrollador:

1. **Clonar el repo**
   ```bash
   git clone <URL_DEL_REPO>
   ```

2. **Crear su propia rama**
   ```bash
   git checkout -b feature/nombre-feature
   ```

3. **Seguir los pasos de instalación** (arriba)

4. **Trabajar y hacer commits**
   ```bash
   git add .
   git commit -m "Descripción del cambio"
   git push origin feature/nombre-feature
   ```

5. **Crear Pull Request** en GitHub para revisión

## 🧪 Testing

```bash
# Test de PJSUA2
python test_pjsua2.py

# Tests unitarios (cuando se implementen)
# pytest tests/
```

## 📝 Notas Importantes

- **WSL2**: El audio en WSL2 es limitado. PJSUA2 funcionará pero sin dispositivos de audio locales.
- **Puerto 5060**: El puerto SIP estándar. Asegúrate de que esté disponible.
- **IP Local**: En WSL, la IP será diferente a la de Windows (ej: 172.23.x.x).

## 🗓️ Timeline

- **Duración estimada**: 1 mes
- **Equipo**: 4 desarrolladores
- **Fecha objetivo**: 30/01/2026

## 📞 Soporte

Para problemas de instalación o configuración, contactar al equipo.

## 📄 Licencia

[Definir según el proyecto]
