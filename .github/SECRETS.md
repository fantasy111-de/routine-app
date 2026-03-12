# GitHub Secrets Configuration

Este arquivo documenta como configurar segredos no GitHub para CI/CD avançado.

## 🔐 Como adicionar Segredos

1. Acesse seu repositório no GitHub
2. Settings → Secrets and variables → Actions
3. Clique em "New repository secret"
4. Adicione o nome e valor

## 📋 Segredos Úteis

### Para Deploy em Produção

```
PRODUCTION_API_URL=https://api.example.com
PRODUCTION_API_KEY=sua-chave-aqui
```

### Para Notificações

```
SLACK_WEBHOOK=https://hooks.slack.com/services/...
GITHUB_TOKEN=ghp_...
```

### Para AWS

```
AWS_ACCESS_KEY_ID=AKIA...
AWS_SECRET_ACCESS_KEY=...
AWS_REGION=us-east-1
AWS_S3_BUCKET=routine-app-prod
```

### Para Azure

```
AZURE_STORAGE_CONNECTION_STRING=DefaultEndpointsProtocol=...
AZURE_RESOURCE_GROUP=routine-app
```

## 📝 Usando Segredos nos Workflows

### Exemplo 1: Deploy com variáveis de ambiente

```yaml
- name: Deploy
  env:
    API_KEY: ${{ secrets.PRODUCTION_API_KEY }}
    API_URL: ${{ secrets.PRODUCTION_API_URL }}
  run: npm run deploy
```

### Exemplo 2: Upload para S3

```yaml
- name: Upload to S3
  uses: jakejarvis/s3-sync-action@master
  with:
    args: --acl public-read
  env:
    AWS_S3_BUCKET: ${{ secrets.AWS_S3_BUCKET }}
    AWS_ACCESS_KEY_ID: ${{ secrets.AWS_ACCESS_KEY_ID }}
    AWS_SECRET_ACCESS_KEY: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
    AWS_REGION: ${{ secrets.AWS_REGION }}
    SOURCE_DIR: "www"
```

### Exemplo 3: Notificação Slack

```yaml
- name: Notify Slack on failure
  if: failure()
  uses: slackapi/slack-github-action@v1
  with:
    webhook-url: ${{ secrets.SLACK_WEBHOOK }}
    payload: |
      {
        "text": "❌ Build failed for ${{ github.repository }}",
        "blocks": [
          {
            "type": "section",
            "text": {
              "type": "mrkdwn",
              "text": "Branch: ${{ github.ref }}\nCommit: ${{ github.sha }}"
            }
          }
        ]
      }
```

## 🚨 Boas Práticas

- ✅ Nunca commit segredos no código
- ✅ Use nomes descritivos para segredos
- ✅ Regenere chaves comprometidas imediatamente
- ✅ Limpe segredos não utilizados
- ✅ Documente quais segredos são necessários

## 🔒 Segurança

- Segredos são criptografados e nunca aparecem em logs
- Cada job tem um token único do GitHub
- Use `GITHUB_TOKEN` para autenticação interna

---

**Referência:** [GitHub Secrets Documentation](https://docs.github.com/en/actions/security-guides/encrypted-secrets)
