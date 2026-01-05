# Guía: Subir Proyecto a GitHub

## 🚀 Método Rápido (Recomendado)

Ejecuta el script automático:

```bash
cd /home/tmata/ai-voice-poc
bash setup_github.sh
```

El script te guiará paso a paso.

---

## 📝 Método Manual

Si prefieres hacerlo manualmente, sigue estos pasos:

### 1. Configurar tu identidad en Git

```bash
cd /home/tmata/ai-voice-poc
git config user.name "Tu Nombre Completo"
git config user.email "tu.email@ejemplo.com"
```

### 2. Verificar los archivos preparados

```bash
git status
```

Deberías ver:
- .gitignore
- README.md
- requirements.txt
- test_pjsua2.py

### 3. Hacer el commit inicial

```bash
git add .gitignore README.md requirements.txt test_pjsua2.py
git commit -m "Initial commit: Setup proyecto AI Voice PoC con PJSUA2 verificado"
```

### 4. Crear el repositorio en GitHub

1. Ve a: https://github.com/new
2. Configuración del repositorio:
   - **Nombre**: `ai-voice-poc`
   - **Descripción**: `SIP to WebSocket Streaming Audio Gateway con AI Agent`
   - **Visibilidad**: Privado (para tu equipo)
   - ⚠️ **NO marques**: README, .gitignore, license
3. Click en "Create repository"

### 5. Conectar tu repositorio local con GitHub

Copia la URL del repositorio (aparecerá en la página) y ejecuta:

```bash
git remote add origin https://github.com/TU_USUARIO/ai-voice-poc.git
```

### 6. Subir el código

```bash
git push -u origin main
```

Si es tu primera vez, GitHub te pedirá autenticación:
- **Opción 1**: Personal Access Token (recomendado)
- **Opción 2**: GitHub CLI (gh)
- **Opción 3**: SSH key

---

## 👥 Agregar Colaboradores

Una vez creado el repositorio:

1. Ve a tu repositorio en GitHub
2. Click en **Settings** (Configuración)
3. Click en **Collaborators** (en el menú izquierdo)
4. Click en **Add people**
5. Busca a tus 3 compañeros por username o email
6. Envíales la invitación

---

## 📤 Compartir con tu Equipo

Envía a tus compañeros:

### URL del Repositorio
```
https://github.com/TU_USUARIO/ai-voice-poc
```

### Instrucciones para Clonar

```bash
# Clonar el repositorio
git clone https://github.com/TU_USUARIO/ai-voice-poc.git
cd ai-voice-poc

# Crear entorno virtual
python3 -m venv venv
source venv/bin/activate

# Instalar PJSUA2 (ver README.md para instrucciones detalladas)
# Luego instalar otras dependencias:
pip install -r requirements.txt

# Verificar instalación
python test_pjsua2.py
```

---

## 🔐 Autenticación con GitHub

### Opción A: Personal Access Token (PAT)

1. Ve a: https://github.com/settings/tokens
2. Click en "Generate new token" → "Generate new token (classic)"
3. Configuración:
   - **Note**: "AI Voice PoC Development"
   - **Expiration**: 90 días (o custom)
   - **Scopes**: Marca `repo` (acceso completo a repositorios privados)
4. Click "Generate token"
5. **COPIA EL TOKEN** (solo se muestra una vez)
6. Cuando Git pida contraseña, usa el token en lugar de tu contraseña

### Opción B: GitHub CLI

```bash
# Instalar GitHub CLI
sudo apt install gh

# Autenticar
gh auth login

# Sigue las instrucciones interactivas
```

### Opción C: SSH Key

```bash
# Generar SSH key
ssh-keygen -t ed25519 -C "tu.email@ejemplo.com"

# Copiar la clave pública
cat ~/.ssh/id_ed25519.pub

# Agrégala en: https://github.com/settings/keys
```

---

## ❓ Troubleshooting

### Error: "fatal: empty ident name not allowed"
```bash
git config user.name "Tu Nombre"
git config user.email "tu@email.com"
```

### Error: "fatal: remote origin already exists"
```bash
git remote remove origin
git remote add origin <URL_DEL_REPO>
```

### Error: "Permission denied (publickey)"
- Usa Personal Access Token en lugar de contraseña
- O configura SSH key (ver arriba)

### Error: "failed to push some refs"
```bash
# Si el repo remoto tiene commits que no tienes localmente
git pull origin main --rebase
git push -u origin main
```

---

## 🎯 Siguiente Paso

Una vez subido el repositorio y agregados los colaboradores, todos pueden empezar a trabajar en branches separados:

```bash
# Cada desarrollador crea su branch
git checkout -b feature/nombre-feature

# Trabaja en su código
git add .
git commit -m "Descripción del cambio"
git push origin feature/nombre-feature

# Luego crea un Pull Request en GitHub
```

---

## ✅ Checklist Final

- [ ] Repositorio creado en GitHub
- [ ] Código subido exitosamente
- [ ] README.md visible en GitHub
- [ ] 3 compañeros agregados como colaboradores
- [ ] URL compartida con el equipo
- [ ] Todos pueden clonar el repositorio

---

**¿Necesitas ayuda?** Contacta al equipo.
