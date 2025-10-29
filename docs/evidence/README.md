# 📸 Evidências de Execução - Cinema App

Este diretório contém todas as evidências visuais da execução dos testes automatizados, incluindo screenshots dos logs, relatórios e resultados.

## Estrutura das Evidências

```
evidence/
├── README.md                    # Este guia
├── backend-logs/               # Evidências dos testes de API
│   └── log back.PNG           # Screenshot do relatório Robot Framework Backend
└── frontend-logs/              # Evidências dos testes de UI
    └── log ui.PNG             # Screenshot do relatório Robot Framework Frontend
```

## Tipos de Evidências

### 🤖 **Testes Automatizados Backend (API)**
- **Relatórios Robot Framework**: Screenshots dos arquivos `log.html` e `report.html`
- **Métricas de Execução**: Tempo, taxa de sucesso, cobertura
- **Logs de Erro**: Screenshots de falhas e debugging
- **Validações de API**: Respostas e status codes

### 🖥️ **Testes Automatizados Frontend (UI)**
- **Relatórios Robot Framework**: Screenshots dos relatórios de UI
- **Screenshots de Navegador**: Capturas automáticas durante execução
- **Validações de Interface**: Elementos encontrados/não encontrados
- **Fluxos de Usuário**: Evidências dos cenários executados



## Como Adicionar Evidências

### 1. **Screenshots de Relatórios Robot Framework**
```bash
# Após executar os testes, capturar:
# - Página principal do report.html
# - Seção de estatísticas
# - Detalhes de testes falhados (se houver)
```

### 2. **Screenshots de Execução**
```bash
# Durante a execução, capturar:
# - Terminal com comando de execução
# - Progresso dos testes em tempo real
# - Mensagens de sucesso/erro
```

### 3. **Screenshots de Navegador (UI)**
```bash
# Robot Framework captura automaticamente em falhas
# Para capturas manuais, usar:
# - Páginas principais da aplicação
# - Estados de erro
# - Validações visuais importantes
```

## Nomenclatura de Arquivos

### Arquivos Atuais:
```
- log back.PNG     # Relatório dos testes de API (Robot Framework)
- log ui.PNG       # Relatório dos testes de UI (Robot Framework)
```

### Padrão Recomendado para Novos Arquivos:
```
[tipo]-[modulo]-[data].png

Exemplos:
- report-backend-20241201.png
- execution-auth-tests-20241201.png
- screenshot-login-page-20241201.png
```

### Organização por Data:
```
backend-logs/
├── 2024-12-01/
│   ├── morning-execution/
│   └── afternoon-fixes/
└── 2024-12-02/
    └── final-validation/
```

## Referências nos Relatórios

### Como Referenciar:
```markdown
## Evidências de Execução

### Testes Backend (API)
![Relatório Robot Framework Backend](../evidence/backend-logs/log%20back.PNG)
*Figura 1: Relatório de execução dos testes de API*

### Testes Frontend (UI)  
![Relatório Robot Framework Frontend](../evidence/frontend-logs/log%20ui.PNG)
*Figura 2: Relatório de execução dos testes de UI*
```

## Boas Práticas

### ✅ **Fazer:**
- Capturar evidências imediatamente após execução
- Usar nomes descritivos para os arquivos
- Incluir data/hora nas capturas
- Organizar por tipo de teste
- Referenciar nos relatórios correspondentes

### ❌ **Evitar:**
- Screenshots com informações sensíveis
- Arquivos muito grandes (comprimir se necessário)
- Nomes genéricos como "screenshot1.png"
- Misturar evidências de diferentes execuções

## Documentação Relacionada

- [Relatório de Execução Backend](../doc-Back/test-execution-report.md)
- [Relatório de Execução Frontend](../doc-Front/test-execution-report-ui.md)
- [Testes Automatizados Backend](../../automated-tests-back/README.md)
- [Testes Automatizados Frontend](../../automated-tests-front/README.md)
- [Testes Manuais](../../manual-tests/README.md)

---

**Nota:** Este diretório serve como repositório central de evidências para demonstrar a execução e validação dos testes do projeto Cinema App.
