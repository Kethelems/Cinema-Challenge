# 🤖 Smart QA Prompt - Cinema App Evolution

## Contexto do Projeto

**Sistema:** Cinema App - Plataforma de reserva de ingressos  
**Stack:** Node.js (API) + React (Frontend) + MongoDB  
**Framework de Testes:** Robot Framework + Selenium + Postman  
**Status Atual:** 84.6% de sucesso nos testes automatizados  

---

## 🎯 Prompt Otimizado para IA

```
Você é um QA Engineer sênior especializado em automação de testes para aplicações web críticas. 

Analise meu projeto Cinema App com as seguintes características:

**CONTEXTO TÉCNICO:**
- API REST com autenticação JWT (Node.js/Express)
- Frontend React com componentes dinâmicos
- Banco MongoDB com dados de filmes, sessões e reservas
- Robot Framework para automação (29 cenários API + 15 cenários UI)
- Taxa atual: 84.6% sucesso (33/39 testes passando)

**FUNCIONALIDADES CRÍTICAS:**
- Autenticação (admin/user) com controle de acesso
- Gestão de filmes, sessões e salas
- Sistema de reservas com validação de assentos
- Interface responsiva com estados de loading

**PROBLEMAS IDENTIFICADOS:**
- 6 testes falhando por mensagens de erro inconsistentes
- Elementos React dinâmicos causando instabilidade nos testes UI
- Falta de testes de concorrência para reservas simultâneas
- Ausência de validações de performance e segurança

**ANÁLISE SOLICITADA:**

1. **GAPS CRÍTICOS DE COBERTURA:**
   - Que cenários de reserva simultânea devo implementar?
   - Quais validações de segurança são essenciais para cinema?
   - Como testar estados de erro da API de forma robusta?

2. **OTIMIZAÇÃO DE TESTES EXISTENTES:**
   - Como estabilizar testes UI com componentes React dinâmicos?
   - Estratégias para reduzir os 6 testes falhando
   - Padrões para melhorar manutenibilidade do Robot Framework

3. **CENÁRIOS ESPECÍFICOS DE CINEMA:**
   - Testes de overbooking e validação de capacidade
   - Fluxos de cancelamento e reembolso
   - Validação de horários e conflitos de sessão
   - Testes de acessibilidade para seleção de assentos

4. **AUTOMAÇÃO AVANÇADA:**
   - Como implementar testes de carga para picos de venda?
   - Estratégias de data-driven testing para múltiplos filmes/sessões
   - Integração com CI/CD considerando dependências de banco

5. **MÉTRICAS E MONITORAMENTO:**
   - KPIs essenciais para qualidade de sistema de cinema
   - Como medir performance de reservas em tempo real?
   - Alertas automáticos para falhas críticas

**RESTRIÇÕES:**
- Manter Robot Framework como base
- Considerar ambiente local (localhost)
- Focar em ROI e implementação prática
- Compatibilidade com stack atual

**FORMATO ESPERADO:**
- Cenários específicos com código Robot Framework
- Priorização por impacto de negócio
- Exemplos práticos e implementáveis
- Roadmap de 30/60/90 dias

Seja específico, prático e foque em melhorias que aumentem a confiabilidade dos testes e a cobertura de cenários críticos de negócio.
```

---

## 🚀 Como Usar Este Prompt

### **Passo 1: Preparação**
1. Copie o prompt acima
2. Adicione contexto específico do momento
3. Cole em ChatGPT, Claude ou Gemini

### **Passo 2: Personalização**
Adicione detalhes como:
```
"Contexto adicional: Acabei de corrigir 6 testes que falhavam por mensagens de erro. 
Agora preciso focar em testes de concorrência pois identificamos que múltiplos usuários 
podem reservar o mesmo assento simultaneamente."
```

### **Passo 3: Implementação**
- Aguarde análise completa
- Implemente sugestões por prioridade
- Documente resultados

---

## 🎯 Cenários de Uso Específicos

### **Para Correção de Falhas:**
```
"Com base no prompt acima, tenho 3 testes falhando com erro 'User role user is not authorized'. 
Como padronizar as validações de mensagens de erro nos meus testes Robot Framework?"
```

### **Para Novos Recursos:**
```
"Seguindo o contexto do prompt, preciso implementar testes para um novo recurso de 
'reserva de grupo' onde um usuário pode reservar até 8 assentos. Que cenários devo cobrir?"
```

### **Para Performance:**
```
"Baseado no prompt, como implementar testes de carga para simular 100 usuários 
tentando reservar ingressos simultaneamente durante lançamento de filme popular?"
```

---

## 📊 Métricas de Sucesso

### **Quantitativas:**
- **Taxa de sucesso:** 84.6% → 95%+ 
- **Tempo de execução:** <10 minutos
- **Cobertura crítica:** 100% dos fluxos de reserva
- **Detecção de bugs:** 90%+ antes de produção

### **Qualitativas:**
- **Confiabilidade:** Testes estáveis e reproduzíveis
- **Manutenibilidade:** Código limpo e documentado
- **Escalabilidade:** Fácil adição de novos cenários
- **ROI:** Redução de bugs em produção

---

## 💡 Diferencial Deste Prompt

### **Vs. Prompt Genérico:**
- ✅ **Específico para cinema** - Considera regras de negócio únicas
- ✅ **Contexto técnico real** - Stack e ferramentas atuais
- ✅ **Problemas concretos** - Baseado em falhas reais identificadas
- ✅ **Implementação prática** - Foco em Robot Framework

### **Vs. Prompt do Amigo:**
- ✅ **Mais detalhado** - Contexto completo do projeto
- ✅ **Métricas específicas** - 84.6% sucesso, 6 falhas, etc.
- ✅ **Roadmap temporal** - 30/60/90 dias
- ✅ **Exemplos de uso** - Cenários específicos de aplicação

---

**Observação:** Este prompt evolui com o projeto. Atualize regularmente com novos contextos, problemas identificados e melhorias implementadas para manter a relevância das sugestões da IA.
