# GitHub Setup & CI/CD com GitHub Actions

## 📋 Configuração Realizada

Dois workflows de CI/CD foram configurados para seu projeto:

### 1. **CI Workflow** (`ci.yml`)

Executa automaticamente em:

- Push para `main` ou `develop`
- Pull requests para `main` ou `develop`

**Etapas:**

- ✅ Instala dependências
- ✅ Executa ESLint (linting)
- ✅ Executa testes unitários (headless)
- ✅ Faz build da aplicação
- ✅ Armazena artefatos do build

Testa com Node.js 18.x e 20.x (matrix strategy)

### 2. **Production Build Workflow** (`production-build.yml`)

Executa apenas em:

- Push para `main`
- Tags versionadas (`v*`)

**Etapas:**

- ✅ Build para produção
- ✅ Gera informações de versão
- ✅ Armazena build de produção

---

## 🚀 Como Usar

### Pré-requisitos

- Repositório criado no GitHub
- Código feito push para GitHub

### 1. Verificar Status dos Workflows

```bash
# No seu repositório GitHub, acesse:
Settings > Actions > General
```

### 2. Ver Execução dos Workflows

```
Abra a aba "Actions" no seu repositório GitHub
```

### 3. Configurar Branch Protection (Recomendado)

```
Settings > Branches > Add rule > main

Ativar: "Require status checks to pass before merging"
Selecionar os jobs: build (18.x e 20.x)
```

### 4. Adicionar Badge de Status

Cole no seu `README.md`:

```markdown
[![CI](https://github.com/SEU_USUARIO/routine-app/actions/workflows/ci.yml/badge.svg)](https://github.com/SEU_USUARIO/routine-app/actions)
```

---

## 🔧 Customizações Possíveis

### Adicionar Deploy Automático

```yaml
- name: Deploy to production
  if: github.ref == 'refs/heads/main'
  run: npm run deploy
```

### Notificações Slack

```yaml
- name: Slack notification
  if: failure()
  uses: slackapi/slack-github-action@v1
  with:
    webhook-url: ${{ secrets.SLACK_WEBHOOK }}
```

### Deploy para AWS/Azure

Veja documentações:

- [AWS S3 Deploy](https://github.com/marketplace/actions/deploy-to-aws-s3)
- [Azure Static Web Apps](https://github.com/marketplace/actions/azure-static-web-apps-deploy)

---

## 📝 Próximas Ações

1. **Fazer push do código:**

   ```bash
   git add .github/
   git commit -m "feat: adicionar CI/CD com GitHub Actions"
   git push origin main
   ```

2. **Verificar execução:**
   - Acesse seu repositório → Actions
   - Aguarde os workflows executarem

3. **Configurar segredos** (se necessário):
   - Settings > Secrets and variables > Actions
   - Adicione chaves de API, tokens, etc.

4. **Personalizar workflows:**
   - Edite `.github/workflows/*.yml` conforme necessário
   - Teste localmente com [act](https://github.com/nektos/act)

---

## 🐛 Troubleshooting

**Workflows não executando?**

- Verifique permissões em Settings > Actions > General
- Certifique-se de estar na branch correta

**Build falhando?**

- Verifique os logs na aba Actions
- Rode localmente: `npm run build`

**Testes falhando?**

- Execute localmente: `npm test`
- Verifique o Chrome Headless está disponível

---

## 📚 Referências

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Node.js GitHub Actions Setup](https://github.com/actions/setup-node)
- [Angular CI Testing](https://angular.io/guide/testing)
