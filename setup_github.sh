#!/bin/bash

# Script para subir el proyecto a GitHub
# Ejecutar: bash setup_github.sh

echo "================================================"
echo "Setup GitHub para AI Voice PoC"
echo "================================================"
echo ""

# Paso 1: Configurar Git user
echo "Paso 1: Configurar tu identidad de Git"
echo "--------------------------------------"
read -p "Ingresa tu nombre completo: " git_name
read -p "Ingresa tu email de GitHub: " git_email

git config user.name "$git_name"
git config user.email "$git_email"

echo "✓ Git configurado con:"
echo "  Nombre: $git_name"
echo "  Email: $git_email"
echo ""

# Paso 2: Commit inicial
echo "Paso 2: Hacer commit inicial"
echo "-----------------------------"
git add .gitignore README.md requirements.txt test_pjsua2.py
git commit -m "Initial commit: Setup proyecto AI Voice PoC con PJSUA2 verificado"
echo "✓ Commit inicial creado"
echo ""

# Paso 3: Conectar con GitHub
echo "Paso 3: Conectar con repositorio de GitHub"
echo "-------------------------------------------"
echo ""
echo "Ve a GitHub y crea un nuevo repositorio:"
echo "  1. Ve a https://github.com/new"
echo "  2. Nombre sugerido: ai-voice-poc"
echo "  3. Descripción: SIP to WebSocket Streaming Audio Gateway con AI Agent"
echo "  4. Dejalo PRIVADO (para compartir solo con tu equipo)"
echo "  5. NO inicialices con README, .gitignore o license"
echo "  6. Click 'Create repository'"
echo ""
read -p "Ingresa la URL del repositorio (ej: https://github.com/usuario/ai-voice-poc.git): " repo_url

git remote add origin "$repo_url"
echo "✓ Repositorio remoto agregado"
echo ""

# Paso 4: Push inicial
echo "Paso 4: Subir el código a GitHub"
echo "----------------------------------"
echo "Ejecutando: git push -u origin main"
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "================================================"
    echo "✓ ¡Repositorio subido exitosamente!"
    echo "================================================"
    echo ""
    echo "URL del repositorio: $repo_url"
    echo ""
    echo "📝 INSTRUCCIONES PARA TUS COMPAÑEROS:"
    echo "-----------------------------------"
    echo "1. Compartir esta URL con tu equipo: $repo_url"
    echo "2. Ellos deben ejecutar:"
    echo "   git clone $repo_url"
    echo "   cd ai-voice-poc"
    echo "3. Seguir las instrucciones en README.md"
    echo ""
    echo "💡 AGREGAR COLABORADORES:"
    echo "------------------------"
    echo "Ve a: $repo_url/settings/access"
    echo "Click 'Add people' y agrega a tus 3 compañeros"
    echo ""
else
    echo ""
    echo "❌ Error al subir el repositorio"
    echo "Verifica:"
    echo "  - Que la URL del repositorio sea correcta"
    echo "  - Que tengas permisos de escritura"
    echo "  - Que hayas autenticado con GitHub (puede pedir usuario/token)"
    echo ""
fi
