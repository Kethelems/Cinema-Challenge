# Mapa Mental: Rotas da API

## 🔗 Estrutura Completa das Rotas

### 🔐 AUTENTICAÇÃO (`/auth`)
```
POST /auth/register     - Registro de usuário
POST /auth/login        - Login (retorna JWT)
GET  /auth/me          - Dados do usuário logado
PUT  /auth/profile     - Atualizar perfil
```

### 👥 USUÁRIOS (`/users`) - Admin Only
```
GET    /users          - Listar todos usuários
GET    /users/{id}     - Detalhes do usuário
PUT    /users/{id}     - Atualizar usuário
DELETE /users/{id}     - Remover usuário
```

### 🎬 FILMES (`/movies`)
```
GET    /movies         - Listar filmes (público)
GET    /movies/{id}    - Detalhes do filme (público)
POST   /movies         - Criar filme (admin)
PUT    /movies/{id}    - Atualizar filme (admin)
DELETE /movies/{id}    - Remover filme (admin)
```

### 🏛️ TEATROS (`/theaters`) - Admin Only
```
GET    /theaters       - Listar teatros
GET    /theaters/{id}  - Detalhes do teatro
POST   /theaters       - Criar teatro
PUT    /theaters/{id}  - Atualizar teatro
DELETE /theaters/{id}  - Remover teatro
```

### ⏰ SESSÕES (`/sessions`)
```
GET    /sessions                    - Listar sessões (público)
GET    /sessions/{id}              - Detalhes da sessão (público)
POST   /sessions                   - Criar sessão (admin)
PUT    /sessions/{id}              - Atualizar sessão (admin)
DELETE /sessions/{id}              - Remover sessão (admin)
PUT    /sessions/{id}/reset-seats  - Reset assentos (admin)
```

### 🎫 RESERVAS (`/reservations`)
```
GET    /reservations     - Listar reservas (usuário: suas / admin: todas)
GET    /reservations/{id} - Detalhes da reserva
POST   /reservations     - Criar reserva (usuário logado)
DELETE /reservations/{id} - Cancelar reserva
```

## 🔒 Autenticação e Autorização

### Headers Obrigatórios
```
Content-Type: application/json
Authorization: Bearer {jwt_token}  // Para rotas protegidas
```

### Níveis de Acesso
- **Público**: Filmes e sessões (GET)
- **Usuário Logado**: Perfil, reservas
- **Admin**: CRUD completo de todos recursos

### Tokens JWT
- **Geração**: POST /auth/login
- **Validação**: Middleware em rotas protegidas
- **Payload**: {userId, email, role, exp}
- **Storage**: localStorage (frontend)

## 📊 Payloads Principais

### Registro/Login
```json
// POST /auth/register
{
  "name": "string",
  "email": "string", 
  "password": "string"
}

// POST /auth/login
{
  "email": "string",
  "password": "string"
}
```

### Filme
```json
// POST/PUT /movies
{
  "title": "string",
  "genre": "string",
  "rating": "string",
  "duration": "number",
  "director": "string",
  "cast": "string",
  "poster": "string",
  "synopsis": "string",
  "releaseDate": "date"
}
```

### Teatro
```json
// POST/PUT /theaters
{
  "name": "string",
  "location": "string",
  "capacity": "number",
  "seatLayout": "object"
}
```

### Sessão
```json
// POST/PUT /sessions
{
  "movieId": "number",
  "theaterId": "number", 
  "datetime": "datetime",
  "price": "number"
}
```

### Reserva
```json
// POST /reservations
{
  "sessionId": "number",
  "seats": ["array"],
  "paymentMethod": "string"
}
```

## ⚡ Status Codes
- **200**: Sucesso
- **201**: Criado
- **400**: Dados inválidos
- **401**: Não autenticado
- **403**: Sem permissão
- **404**: Não encontrado
- **500**: Erro interno
