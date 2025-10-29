# Cinema App - Cenários de Teste Manual UI

Este documento contém cenários detalhados de teste manual para a interface do usuário (UI) da aplicação Cinema App.

## 🔐 Testes de Autenticação UI

### CT-UI-001 – Registrar novo usuário via interface
**Prioridade:** 🔴 Alta  
**Tags:** @ui @registro @positivo @regressao  
**Isolamento de Dados:** Email com timestamp deve ser usado para evitar duplicação

**Pré-condição:**
- Frontend rodando em http://localhost:5000
- API backend funcionando
- Navegador Chrome disponível

**Dados de Teste:**
```
Nome: Test User QA
Email: testuser_<timestamp>@example.com
Senha: password123
Confirmar Senha: password123
```

**Passos Detalhados:**
1. Abrir navegador Chrome
2. Navegar para http://localhost:5000/register
3. Aguardar carregamento completo da página
4. Preencher campo "Nome" com dados de teste
5. Preencher campo "Email" com email único
6. Preencher campo "Senha" 
7. Preencher campo "Confirmar Senha"
8. Clicar no botão "Cadastrar"

**Resultado Esperado:**
- Redirecionamento para página inicial ou dashboard
- Usuário logado automaticamente
- Mensagem de sucesso exibida

**Pós-condição:**
- Usuário criado no banco de dados
- Sessão ativa no navegador

---

### CT-UI-002 – Login com credenciais válidas
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @login @autenticacao @positivo @regressao  
**Isolamento de Dados:** Usuário deve existir previamente

**Pré-condição:**
- Usuário registrado: testuser@example.com / password123
- Frontend acessível

**Dados de Teste:**
```
Email: testuser@example.com
Senha: password123
```

**Passos Detalhados:**
1. Navegar para http://localhost:5000/login
2. Aguardar carregamento do formulário
3. Inserir email nos dados de teste
4. Inserir senha nos dados de teste
5. Clicar no botão "Entrar"

**Resultado Esperado:**
- Redirecionamento para página inicial
- Interface mostra usuário logado
- Menu de usuário disponível

**Pós-condição:**
- Token armazenado no localStorage
- Sessão ativa

---

### CT-UI-003 – Login de administrador
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @admin @autenticacao @positivo  
**Isolamento de Dados:** Admin deve existir no sistema

**Pré-condição:**
- Usuário admin: admintest@example.com / admin123

**Dados de Teste:**
```
Email: admintest@example.com
Senha: admin123
```

**Passos Detalhados:**
1. Navegar para http://localhost:5000/login
2. Inserir credenciais de admin
3. Clicar em "Entrar"
4. Verificar acesso a funcionalidades administrativas

**Resultado Esperado:**
- Login bem-sucedido
- Menu administrativo visível
- Acesso a /admin permitido

---

## 🎬 Testes Administrativos - Filmes

### CT-UI-004 – Acessar gestão de filmes como admin
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @filmes @positivo  
**Isolamento de Dados:** Admin logado previamente

**Pré-condição:**
- Usuário admin autenticado
- Interface administrativa disponível

**Passos Detalhados:**
1. Fazer login como admin (CT-UI-003)
2. Navegar para http://localhost:5000/admin
3. Localizar seção "Filmes" ou "Movies"
4. Clicar para acessar gestão de filmes
5. Verificar interface de CRUD

**Resultado Esperado:**
- Página de gestão de filmes carregada
- Lista de filmes existentes
- Botões para criar/editar/excluir

**Pós-condição:**
- Interface administrativa funcional

---

### CT-UI-005 – Criar novo filme via interface admin
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @filmes @criacao @positivo  
**Isolamento de Dados:** Título único para evitar duplicação

**Pré-condição:**
- Admin logado e na página de gestão de filmes

**Dados de Teste:**
```
Título: Filme Teste QA <timestamp>
Sinopse: Filme criado para testes automatizados
Diretor: Diretor Teste
Gêneros: Drama, Ação
Duração: 120
Classificação: PG-13
Data de Lançamento: 2024-12-01
```

**Passos Detalhados:**
1. Na página de gestão de filmes
2. Clicar em "Novo Filme" ou "Adicionar"
3. Preencher todos os campos obrigatórios
4. Selecionar gêneros apropriados
5. Inserir data de lançamento válida
6. Clicar em "Salvar" ou "Criar"

**Resultado Esperado:**
- Filme criado com sucesso
- Redirecionamento para lista de filmes
- Novo filme aparece na listagem

---

## 🏛️ Testes Administrativos - Salas

### CT-UI-006 – Criar nova sala de cinema
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @salas @criacao @positivo  
**Isolamento de Dados:** Nome único para sala

**Pré-condição:**
- Admin autenticado
- Acesso à gestão de salas

**Dados de Teste:**
```
Nome: Sala QA <timestamp>
Capacidade: 150
Tipo: IMAX
```

**Passos Detalhados:**
1. Navegar para gestão de salas/teatros
2. Clicar em "Nova Sala"
3. Preencher nome único
4. Definir capacidade
5. Selecionar tipo de sala
6. Salvar configurações

**Resultado Esperado:**
- Sala criada no sistema
- Disponível para criação de sessões

---

### CT-UI-007 – Criar sessão de filme
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @sessoes @criacao @positivo  
**Isolamento de Dados:** Filme e sala devem existir

**Pré-condição:**
- Filme cadastrado no sistema
- Sala disponível
- Admin autenticado

**Dados de Teste:**
```
Filme: [Selecionar filme existente]
Sala: [Selecionar sala criada]
Data/Hora: 2024-12-15 20:00
Preço Inteiro: R$ 25,00
Preço Meia: R$ 12,50
```

**Passos Detalhados:**
1. Acessar gestão de sessões
2. Clicar em "Nova Sessão"
3. Selecionar filme do dropdown
4. Escolher sala disponível
5. Definir data e horário
6. Configurar preços
7. Confirmar criação

**Resultado Esperado:**
- Sessão criada e disponível
- Assentos inicializados como livres

---

## 👥 Testes Administrativos - Usuários

### CT-UI-008 – Listar usuários do sistema
**Prioridade:** 🟡 Média  
**Tags:** @ui @admin @usuarios @consulta @positivo  
**Isolamento de Dados:** Usuários devem existir no sistema

**Pré-condição:**
- Admin autenticado
- Usuários cadastrados no sistema

**Passos Detalhados:**
1. Navegar para gestão de usuários
2. Verificar listagem de usuários
3. Confirmar paginação (se aplicável)
4. Verificar filtros disponíveis

**Resultado Esperado:**
- Lista de usuários exibida
- Informações básicas visíveis (nome, email, role)
- Controles de paginação funcionais

---

### CT-UI-009 – Promover usuário a administrador
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @usuarios @atualizacao @positivo  
**Isolamento de Dados:** Usuário comum deve existir

**Pré-condição:**
- Usuário comum cadastrado
- Admin autenticado na gestão de usuários

**Dados de Teste:**
```
Usuário: testuser@example.com
Nova Role: admin
```

**Passos Detalhados:**
1. Localizar usuário na lista
2. Clicar em "Editar" ou ícone de edição
3. Alterar role de "user" para "admin"
4. Salvar alterações
5. Verificar mudança na listagem

**Resultado Esperado:**
- Role do usuário atualizada
- Usuário pode acessar área admin

---

## 📊 Testes Administrativos - Dashboard

### CT-UI-010 – Visualizar estatísticas do sistema
**Prioridade:** 🟡 Média  
**Tags:** @ui @admin @dashboard @consulta @positivo  
**Isolamento de Dados:** Dados devem existir para estatísticas

**Pré-condição:**
- Admin autenticado
- Sistema com dados (filmes, usuários, reservas)

**Passos Detalhados:**
1. Acessar dashboard administrativo
2. Verificar métricas exibidas
3. Confirmar gráficos/charts funcionais
4. Testar filtros de período (se disponível)

**Resultado Esperado:**
- Estatísticas precisas exibidas
- Gráficos carregam corretamente
- Dados atualizados em tempo real

---

## 🔒 Testes de Segurança

### CT-UI-011 – Usuário comum tenta acessar área admin
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @seguranca @autorizacao @negativo  
**Isolamento de Dados:** Usuário comum deve existir

**Pré-condição:**
- Usuário comum logado (não admin)

**Dados de Teste:**
```
Usuário: testuser@example.com (role: user)
URL: http://localhost:5000/admin
```

**Passos Detalhados:**
1. Fazer login como usuário comum
2. Tentar navegar diretamente para /admin
3. Verificar comportamento do sistema

**Resultado Esperado:**
- Acesso negado (403 Forbidden)
- Redirecionamento para página inicial
- Mensagem de erro apropriada

**Pós-condição:**
- Usuário permanece na área permitida

---

### CT-UI-012 – Acesso sem autenticação a páginas protegidas
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @seguranca @autenticacao @negativo  
**Isolamento de Dados:** Não aplicável

**Pré-condição:**
- Nenhum usuário logado
- Sessão limpa

**Passos Detalhados:**
1. Limpar cookies/localStorage
2. Tentar acessar /profile
3. Tentar acessar /admin
4. Tentar acessar /reservations

**Resultado Esperado:**
- Redirecionamento para página de login
- Páginas protegidas inacessíveis

---

## 🎫 Testes de Funcionalidades do Usuário

### CT-UI-013 – Navegar e visualizar filmes
**Prioridade:** 🔴 Alta  
**Tags:** @ui @filmes @navegacao @positivo  
**Isolamento de Dados:** Filmes devem estar cadastrados

**Pré-condição:**
- Filmes disponíveis no sistema
- Frontend acessível

**Passos Detalhados:**
1. Acessar página inicial
2. Navegar para seção de filmes
3. Clicar em um filme específico
4. Verificar detalhes do filme

**Resultado Esperado:**
- Lista de filmes carregada
- Detalhes completos exibidos
- Imagens e informações corretas

---

### CT-UI-014 – Visualizar perfil do usuário
**Prioridade:** 🟡 Média  
**Tags:** @ui @perfil @consulta @positivo  
**Isolamento de Dados:** Usuário deve estar logado

**Pré-condição:**
- Usuário autenticado

**Passos Detalhados:**
1. Fazer login no sistema
2. Navegar para /profile
3. Verificar informações exibidas
4. Confirmar dados pessoais

**Resultado Esperado:**
- Dados do usuário exibidos corretamente
- Nome, email visíveis
- Histórico de atividades (se aplicável)

---

### CT-UI-015 – Realizar logout do sistema
**Prioridade:** 🔴 Alta  
**Tags:** @ui @logout @autenticacao @positivo  
**Isolamento de Dados:** Usuário deve estar logado

**Pré-condição:**
- Usuário autenticado no sistema

**Passos Detalhados:**
1. Localizar botão/link de logout
2. Clicar em "Sair" ou "Logout"
3. Confirmar ação (se solicitado)
4. Verificar redirecionamento

**Resultado Esperado:**
- Sessão encerrada
- Redirecionamento para página inicial
- Token removido do localStorage
- Menu de usuário não visível

---

### CT-UI-016 – Tratamento de erros de rede
**Prioridade:** 🟡 Média  
**Tags:** @ui @erro @rede @negativo  
**Isolamento de Dados:** Simular falha de rede

**Pré-condição:**
- Aplicação carregada no navegador

**Passos Detalhados:**
1. Acessar aplicação normalmente
2. Simular perda de conexão (desconectar rede)
3. Tentar realizar ações na interface
4. Verificar mensagens de erro

**Resultado Esperado:**
- Mensagens de erro amigáveis
- Aplicação não trava
- Possibilidade de retry quando conexão retorna

---

## Notas de Execução de Testes UI

### Legenda de Prioridade:
- 🔴 **Crítica/Alta:** Deve ser executada em todo ciclo de teste
- 🟡 **Média:** Importante mas pode ser pulada em releases de emergência  
- 🟢 **Baixa:** Bom ter, executar quando o tempo permitir

### Uso de Tags:
- `@ui`: Todos os testes de interface
- `@positivo`: Cenários de caminho feliz
- `@negativo`: Cenários de tratamento de erro
- `@admin`: Testes que requerem privilégios de admin
- `@seguranca`: Testes focados em segurança
- `@regressao`: Testes para suíte de regressão

### Ambiente de Teste:
- **Frontend:** http://localhost:5000
- **Backend API:** http://localhost:5000
- **Navegador:** Chrome (versão mais recente)
- **Resolução:** 1920x1080 (desktop)

### Gerenciamento de Dados:
- Usar timestamps para geração de dados únicos
- Limpar dados de teste após execução quando possível
- Manter banco de dados de teste separado para isolamento
- Documentar dependências de dados entre casos de teste

### Critérios de Aceitação:
- Interface responsiva e funcional
- Tempos de carregamento aceitáveis (< 3 segundos)
- Mensagens de erro claras e úteis
- Navegação intuitiva e consistente
- Compatibilidade com navegadores principais
