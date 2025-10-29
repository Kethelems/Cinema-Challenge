# Segurança - Testes Manuais

## ⚠️ IMPORTANTE - CREDENCIAIS

### Arquivo Original vs Versão Limpa

- **`Cinema App.postman_collection.json`** - Arquivo original com dados de teste
- **`Cinema App.postman_collection.CLEAN.json`** - Versão limpa para versionamento

### Como Usar

1. **Para desenvolvimento local:**
   - Use o arquivo original com credenciais de teste
   - Configure variáveis de ambiente no Postman

2. **Para versionamento:**
   - Use apenas a versão CLEAN
   - Substitua placeholders por dados reais

### Configuração Segura

```json
{
  "base_url": "http://localhost:3000/api/v1",
  "test_name": "Seu Nome de Teste",
  "test_email": "seu_email@example.com",
  "test_password": "sua_senha_teste",
  "token_user": "token_obtido_via_login",
  "token_admin": "token_admin_obtido_via_login"
}
```

### Boas Práticas

- ✅ Usar variáveis de ambiente
- ✅ Não versionar credenciais reais
- ✅ Usar placeholders em templates
- ❌ Nunca commitar tokens reais
- ❌ Não expor senhas em arquivos