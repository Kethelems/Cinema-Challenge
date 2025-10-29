# Automated UI Tests - Cinema App

## Visão Geral

Este diretório contém a suíte de testes automatizados de UI para o Cinema App Frontend, desenvolvida com Robot Framework e SeleniumLibrary. Os testes cobrem os principais fluxos de usuário da interface web.

---

## Estrutura do Projeto

```
automated-tests-front/
├── resources/                    # Keywords e variáveis reutilizáveis
│   ├── variables/               # Configurações base
│   │   ├── base.resource        # URLs e configurações gerais
│   │   └── variables.resource   # Dados de teste UI
│   └── ui_keywords.resource     # Keywords de interface
├── tests/                       # Suítes de teste UI
│   ├── admin_ui_tests.robot     # Testes de administração
│   ├── auth_ui_tests.robot      # Testes de autenticação
│   ├── movies_ui_tests.robot    # Testes de navegação de filmes
│   ├── profile_ui_tests.robot   # Testes de perfil
│   └── security_ui_tests.robot  # Testes de segurança
└── results/                     # Relatórios de execução
```

---

## Pré-requisitos

### Instalação
```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install robotframework-browser
```

### Ambiente
- **Frontend Cinema App** rodando em `http://localhost:5000`
- **Backend API** rodando em `http://localhost:5000`
- **Chrome/Firefox** instalado
- **WebDriver** configurado

---

## Como Executar

### Executar Todos os Testes UI
```bash
robot tests/
```

### Executar Suíte Específica
```bash
robot tests/auth_ui_tests.robot
robot tests/movies_ui_tests.robot
```

### Executar por Tags
```bash
# Apenas testes de autenticação
robot --include auth tests/

# Apenas testes positivos
robot --include positive tests/

# Testes de segurança
robot --include security tests/
```

---

## Cobertura de Testes

### Módulos Testados

| Módulo | Arquivo | Cenários | Status |
|--------|---------|----------|--------|
| **Administração** | `admin_ui_tests.robot` | 2 | ✅ |
| **Autenticação** | `auth_ui_tests.robot` | 3 | ✅ |
| **Filmes** | `movies_ui_tests.robot` | 2 | ✅ |
| **Perfil** | `profile_ui_tests.robot` | 1 | ✅ |
| **Segurança** | `security_ui_tests.robot` | 2 | ✅ |

**Total: 10 cenários de teste automatizados (UI)**

**Observação:** Este diretório contém apenas os testes de UI. Os testes de API estão em `automated-tests-back/` (39 cenários adicionais).

### Tipos de Teste

- **🟢 Positivos**: Fluxos de sucesso na interface
- **🔴 Negativos**: Validações de erro e restrições
- **🔒 Segurança**: Controle de acesso e autorização
- **📱 Responsividade**: Adaptação a diferentes telas

---

## Tags Disponíveis

| Tag | Descrição | Uso |
|-----|-----------|-----|
| `ui` | Todos os testes de UI | `--include ui` |
| `auth` | Testes de autenticação | `--include auth` |
| `admin` | Testes administrativos | `--include admin` |
| `movies` | Testes de filmes | `--include movies` |
| `profile` | Testes de perfil | `--include profile` |
| `security` | Testes de segurança | `--include security` |
| `positive` | Cenários de sucesso | `--include positive` |
| `negative` | Cenários de erro | `--include negative` |

---

## Keywords Principais

### Interface (`keywords/ui_keywords.resource`)
- `Open Cinema App` - Abrir aplicação
- `Login As Admin` - Login como administrador
- `Login As User` - Login como usuário comum
- `Navigate To Movies` - Navegar para filmes
- `Verify Page Elements` - Verificar elementos da página

---

## Configurações

### Variáveis de Ambiente
```robot
${BASE_URL}           http://localhost:5000
${TEST_NAME}          Test User
${TEST_PASSWORD}      password123
${ADMIN_EMAIL}        admin@example.com
```

### Navegadores Suportados
- **Chrome** (padrão)
- **Firefox**
- **Edge**

---

## Relatórios

Após a execução, os seguintes arquivos são gerados:

- **`log.html`** - Log detalhado com screenshots
- **`report.html`** - Relatório resumido
- **`output.xml`** - Dados estruturados

### Screenshots
- Capturados automaticamente em falhas
- Salvos em `results/screenshots/`
- Incluídos no relatório HTML

### 📸 Evidências Visuais
Screenshots dos relatórios e execuções estão disponíveis em:
- [Evidências Frontend](../docs/evidence/frontend-logs/) - Screenshots dos relatórios e navegador
- [Guia de Evidências](../docs/evidence/README.md) - Como organizar capturas de tela

---

## Troubleshooting

### Problemas Comuns

**Elemento não encontrado**
```
Verificar se a página carregou completamente
Ajustar seletores CSS/XPath
Aumentar timeouts de espera
```

**Timeout de carregamento**
```
Verificar se frontend está rodando
Confirmar conectividade com backend
Aumentar timeout nas configurações
```

**Falhas de login**
```
Verificar credenciais de teste
Confirmar que usuários existem no banco
Limpar cache do navegador
```

---

## Boas Práticas

### Desenvolvimento de Testes UI
- Use waits explícitos ao invés de sleeps
- Implemente seletores robustos
- Capture screenshots em falhas
- Mantenha dados de teste isolados
- Use Page Object Pattern quando possível

### Manutenção
- Execute testes regularmente
- Monitore estabilidade dos seletores
- Atualize conforme mudanças na UI
- Mantenha navegadores atualizados

---

## Documentação Relacionada

- [Testes de API](../automated-tests-back/README.md)
- [Plano de Testes UI](../docs/doc-Front/test-plan-ui.md)
- [README Principal](../README.md)
