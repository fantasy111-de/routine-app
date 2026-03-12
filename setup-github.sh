#!/bin/bash

# Setup script para configurar o repositório GitHub
# Uso: chmod +x setup-github.sh && ./setup-github.sh

set -e

echo "🚀 Configurando GitHub para routine-app..."
echo ""

# Verificar se git está instalado
if ! command -v git &> /dev/null; then
    echo "❌ Git não está instalado!"
    exit 1
fi

# Verificar se está em um repositório git
if [ ! -d .git ]; then
    echo "📝 Inicializando repositório git..."
    git init
    
    echo "Entre com seu nome (GitHub):"
    read github_name
    
    echo "Entre com seu email (GitHub):"
    read github_email
    
    git config user.name "$github_name"
    git config user.email "$github_email"
    
    echo "Entre com a URL remota (ex: https://github.com/seu-usuario/routine-app.git):"
    read repo_url
    
    git remote add origin "$repo_url"
else
    echo "✅ Repositório git já existe"
fi

# Adicionar e fazer commit dos arquivos de workflow
echo ""
echo "📦 Adicionando workflows de CI/CD..."
git add .github/workflows/
git add .github/SETUP.md
git add setup-github.sh

echo "💬 Fazendo commit..."
git commit -m "feat: adicionar CI/CD com GitHub Actions" || echo "⚠️  Nada para fazer commit"

echo ""
echo "🔗 Verificando branch..."
current_branch=$(git rev-parse --abbrev-ref HEAD)
echo "Branch atual: $current_branch"

if [ "$current_branch" != "main" ] && [ "$current_branch" != "master" ]; then
    echo "⚠️  Você está na branch '$current_branch'"
    echo "Recomenda-se usar 'main' como branch principal"
fi

echo ""
echo "✅ Setup concluído!"
echo ""
echo "📋 Próximos passos:"
echo "1. git push -u origin $current_branch"
echo "2. Acesse https://github.com/seu-usuario/routine-app/actions"
echo "3. Verifique se os workflows estão sendo executados"
echo ""
echo "📖 Mais informações em .github/SETUP.md"
