# Relatório de Bugs

Ambiente: ServeRest 3.8.0 local, Newman, 28/12/2026. Evidências extraídas da execução. As expectativas de BUG01 a BUG04 são premissas de qualidade e segurança; o ServeRest é uma API de estudo e alguns comportamentos podem ser intencionais.

## BUG01 — E-mail duplicado aceito ao mudar maiúsculas/minúsculas
- **Severidade:** Média · **Prioridade:** Média · **Status:** Aberto · **Caso:** CT21
- **Pré-condição:** Usuário do CT01 cadastrado
- **Passos:** enviar `POST /usuarios` com o corpo mostrado na evidência.
- **Esperado:** status 400. Cadastro recusado, ignorando maiúsculas.
- **Obtido:** status 201.
- **Impacto:** Uma mesma caixa de e-mail pode gerar várias contas.
- **Evidência** ([arquivo](../evidencias/BUG01.txt)):
```
POST http://localhost:3000/usuarios

{
  "nome": "QA Teste",
  "email": "ADMIN_1798503521378@QA.COM",
  "password": "Senha@123",
  "administrador": "true"
}

--- RESPOSTA: HTTP 201 ---
{
    "message": "Cadastro realizado com sucesso",
    "_id": "8IfqoqLGsiWDceEn"
}

--- ASSERÇÕES QUE FALHARAM ---
expected response to have status code 400 but got 201
```

## BUG02 — Cadastro aceita nome e senha só com espaços
- **Severidade:** Média · **Prioridade:** Média · **Status:** Aberto · **Caso:** CT22
- **Pré-condição:** API disponível
- **Passos:** enviar `POST /usuarios` com o corpo mostrado na evidência.
- **Esperado:** status 400. Cadastro recusado.
- **Obtido:** status 201.
- **Impacto:** Registros sem identificação e senhas triviais.
- **Evidência** ([arquivo](../evidencias/BUG02.txt)):
```
POST http://localhost:3000/usuarios

{
  "nome": "   ",
  "email": "espacos_1798503521378@qa.com",
  "password": "   ",
  "administrador": "true"
}

--- RESPOSTA: HTTP 201 ---
{
    "message": "Cadastro realizado com sucesso",
    "_id": "uVNoTqQI3I7RtRuz"
}

--- ASSERÇÕES QUE FALHARAM ---
expected response to have status code 400 but got 201
```

## BUG03 — Listagem de usuários expõe a senha em texto puro
- **Severidade:** Crítica · **Prioridade:** Alta · **Status:** Aberto · **Caso:** CT23
- **Pré-condição:** Usuário do CT01 cadastrado; sem token
- **Passos:** enviar `GET /usuarios?email=admin_{{run}}@qa.com`.
- **Esperado:** status 200. Resposta sem o campo password.
- **Obtido:** status 200.
- **Impacto:** Qualquer pessoa obtém credenciais, inclusive de administradores.
- **Evidência** ([arquivo](../evidencias/BUG03.txt)):
```
GET http://localhost:3000/usuarios?email=admin_1798503521378@qa.com

--- RESPOSTA: HTTP 200 ---
{
    "quantidade": 1,
    "usuarios": [
        {
            "nome": "QA Teste",
            "email": "admin_1798503521378@qa.com",
            "password": "Senha@123",
            "administrador": "true",
            "_id": "qzmYaZOKFuvfezR0"
        }
    ]
}

--- ASSERÇÕES QUE FALHARAM ---
expected { nome: 'QA Teste', …(4) } to not have property 'password'
```

## BUG04 — Usuário pode ser excluído sem autenticação
- **Severidade:** Crítica · **Prioridade:** Alta · **Status:** Aberto · **Caso:** CT24
- **Pré-condição:** Usuário descartável criado no pré-request; sem token
- **Passos:** enviar `DELETE /usuarios/{{alvoId}}`.
- **Esperado:** status 401. Exclusão negada.
- **Obtido:** status 200.
- **Impacto:** Qualquer pessoa com o _id apaga contas.
- **Evidência** ([arquivo](../evidencias/BUG04.txt)):
```
DELETE http://localhost:3000/usuarios/IPZkjRPQ7gMORps6

--- RESPOSTA: HTTP 200 ---
{
    "message": "Registro excluído com sucesso"
}

--- ASSERÇÕES QUE FALHARAM ---
expected response to have status code 401 but got 200
```
