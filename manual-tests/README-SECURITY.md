# Segurança - Testes Manuais

## ⚠️ IMPORTANTE - CREDENCIAIS

### Arquivo de Collection

- **`Cinema App.postman_collection.json`** - Collection com placeholders seguros

### Como Usar

1. **Para desenvolvimento local:**
   - Configure variáveis de ambiente no Postman
   - Substitua placeholders por dados reais de teste

2. **Para execução:**
   - Use variáveis de ambiente
   - Substitua placeholders por dados válidos

### Configuração Segura

```json
{
  "base_url": "http://localhost:5000/api/v1",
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
