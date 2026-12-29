# Casos de Teste

## CT01 — Cadastrar usuário administrador
- **Módulo:** usuarios · **Prioridade:** Alta
- **Pré-condição:** E-mail ainda não cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "QA Teste", "email": "admin_{{run}}@qa.com", "password": "Senha@123", "administrador": "true"}
```
- **Esperado:** status 201. Cadastro realizado e _id retornado.
- **Obtido:** status 201.
- **Situação:** ✅ Passou

## CT02 — Cadastrar usuário comum
- **Módulo:** usuarios · **Prioridade:** Alta
- **Pré-condição:** E-mail ainda não cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "QA Teste", "email": "comum_{{run}}@qa.com", "password": "Senha@123", "administrador": "false"}
```
- **Esperado:** status 201. Cadastro realizado.
- **Obtido:** status 201.
- **Situação:** ✅ Passou

## CT03 — Impedir e-mail duplicado
- **Módulo:** usuarios · **Prioridade:** Alta
- **Pré-condição:** Usuário do CT01 cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "QA Teste", "email": "admin_{{run}}@qa.com", "password": "Senha@123", "administrador": "true"}
```
- **Esperado:** status 400. Cadastro recusado.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT04 — Validar campos obrigatórios
- **Módulo:** usuarios · **Prioridade:** Média
- **Pré-condição:** API disponível
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{}
```
- **Esperado:** status 400. Erro para cada campo obrigatório.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT05 — Recusar e-mail com formato inválido
- **Módulo:** usuarios · **Prioridade:** Média
- **Pré-condição:** API disponível
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "QA Teste", "email": "email-invalido", "password": "Senha@123", "administrador": "true"}
```
- **Esperado:** status 400. Erro no campo email.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT06 — Login com credenciais válidas
- **Módulo:** login · **Prioridade:** Alta
- **Pré-condição:** Usuário do CT01 cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /login` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"email": "admin_{{run}}@qa.com", "password": "Senha@123"}
```
- **Esperado:** status 200. Token Bearer retornado.
- **Obtido:** status 200.
- **Situação:** ✅ Passou

## CT07 — Recusar senha incorreta
- **Módulo:** login · **Prioridade:** Alta
- **Pré-condição:** Usuário do CT01 cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /login` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"email": "admin_{{run}}@qa.com", "password": "errada"}
```
- **Esperado:** status 401. Acesso negado.
- **Obtido:** status 401.
- **Situação:** ✅ Passou

## CT08 — Login do usuário comum
- **Módulo:** login · **Prioridade:** Alta
- **Pré-condição:** Usuário do CT02 cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /login` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"email": "comum_{{run}}@qa.com", "password": "Senha@123"}
```
- **Esperado:** status 200. Token Bearer retornado.
- **Obtido:** status 200.
- **Situação:** ✅ Passou

## CT09 — Cadastrar produto como administrador
- **Módulo:** produtos · **Prioridade:** Alta
- **Pré-condição:** Token de administrador
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `POST /produtos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "Produto {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
```
- **Esperado:** status 201. Produto criado.
- **Obtido:** status 201.
- **Situação:** ✅ Passou

## CT10 — Impedir cadastro sem token
- **Módulo:** produtos · **Prioridade:** Alta
- **Pré-condição:** Nenhum token enviado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /produtos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "SemToken {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
```
- **Esperado:** status 401. Acesso negado.
- **Obtido:** status 401.
- **Situação:** ✅ Passou

## CT11 — Impedir cadastro por usuário comum
- **Módulo:** produtos · **Prioridade:** Alta
- **Pré-condição:** Token de usuário comum
- **Passos:** 1) Informar o token (tokenComum). 2) Enviar `POST /produtos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "Comum {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
```
- **Esperado:** status 403. Acesso proibido.
- **Obtido:** status 403.
- **Situação:** ✅ Passou

## CT12 — Impedir nome de produto duplicado
- **Módulo:** produtos · **Prioridade:** Média
- **Pré-condição:** Produto do CT09 cadastrado
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `POST /produtos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "Produto {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
```
- **Esperado:** status 400. Cadastro recusado.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT13 — Recusar preço negativo
- **Módulo:** produtos · **Prioridade:** Média
- **Pré-condição:** Token de administrador
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `POST /produtos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "Negativo {{run}}", "preco": -1, "descricao": "Produto de teste", "quantidade": 10}
```
- **Esperado:** status 400. Erro no campo preco.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT14 — Validar contrato da listagem
- **Módulo:** produtos · **Prioridade:** Média
- **Pré-condição:** Ao menos um produto cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `GET /produtos`. 3) Conferir status e resposta.
- **Esperado:** status 200. Resposta conforme o schema.
- **Obtido:** status 200.
- **Situação:** ✅ Passou

## CT15 — Criar carrinho
- **Módulo:** carrinhos · **Prioridade:** Alta
- **Pré-condição:** Produto do CT09 com estoque 10
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `POST /carrinhos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"produtos": [{"idProduto": "{{produtoId}}", "quantidade": 2}]}
```
- **Esperado:** status 201. Carrinho criado.
- **Obtido:** status 201.
- **Situação:** ✅ Passou

## CT16 — Baixar estoque após criar carrinho
- **Módulo:** carrinhos · **Prioridade:** Alta
- **Pré-condição:** Carrinho do CT15 criado
- **Passos:** 1) Não enviar token. 2) Enviar `GET /produtos/{{produtoId}}`. 3) Conferir status e resposta.
- **Esperado:** status 200. Estoque passa de 10 para 8.
- **Obtido:** status 200.
- **Situação:** ✅ Passou

## CT17 — Impedir segundo carrinho
- **Módulo:** carrinhos · **Prioridade:** Média
- **Pré-condição:** Usuário já possui carrinho
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `POST /carrinhos` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"produtos": [{"idProduto": "{{produtoId}}", "quantidade": 1}]}
```
- **Esperado:** status 400. Criação recusada.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT18 — Impedir excluir produto em carrinho
- **Módulo:** carrinhos · **Prioridade:** Alta
- **Pré-condição:** Produto presente em carrinho
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `DELETE /produtos/{{produtoId}}`. 3) Conferir status e resposta.
- **Esperado:** status 400. Exclusão recusada.
- **Obtido:** status 400.
- **Situação:** ✅ Passou

## CT19 — Cancelar compra
- **Módulo:** carrinhos · **Prioridade:** Alta
- **Pré-condição:** Carrinho do CT15 ativo
- **Passos:** 1) Informar o token (tokenAdmin). 2) Enviar `DELETE /carrinhos/cancelar-compra`. 3) Conferir status e resposta.
- **Esperado:** status 200. Carrinho removido.
- **Obtido:** status 200.
- **Situação:** ✅ Passou

## CT20 — Repor estoque após cancelamento
- **Módulo:** carrinhos · **Prioridade:** Alta
- **Pré-condição:** Compra cancelada no CT19
- **Passos:** 1) Não enviar token. 2) Enviar `GET /produtos/{{produtoId}}`. 3) Conferir status e resposta.
- **Esperado:** status 200. Estoque volta para 10.
- **Obtido:** status 200.
- **Situação:** ✅ Passou

## CT21 — Impedir e-mail duplicado com maiúsculas
- **Módulo:** usuarios · **Prioridade:** Média
- **Pré-condição:** Usuário do CT01 cadastrado
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "QA Teste", "email": "ADMIN_{{run}}@QA.COM", "password": "Senha@123", "administrador": "true"}
```
- **Esperado:** status 400. Cadastro recusado, ignorando maiúsculas.
- **Obtido:** status 201.
- **Situação:** ❌ Falhou (BUG01)

## CT22 — Recusar nome e senha só com espaços
- **Módulo:** usuarios · **Prioridade:** Média
- **Pré-condição:** API disponível
- **Passos:** 1) Não enviar token. 2) Enviar `POST /usuarios` com o corpo abaixo. 3) Conferir status e resposta.
```json
{"nome": "   ", "email": "espacos_{{run}}@qa.com", "password": "   ", "administrador": "true"}
```
- **Esperado:** status 400. Cadastro recusado.
- **Obtido:** status 201.
- **Situação:** ❌ Falhou (BUG02)

## CT23 — Não expor senha na consulta
- **Módulo:** usuarios · **Prioridade:** Alta
- **Pré-condição:** Usuário do CT01 cadastrado; sem token
- **Passos:** 1) Não enviar token. 2) Enviar `GET /usuarios?email=admin_{{run}}@qa.com`. 3) Conferir status e resposta.
- **Esperado:** status 200. Resposta sem o campo password.
- **Obtido:** status 200.
- **Situação:** ❌ Falhou (BUG03)

## CT24 — Impedir exclusão sem autenticação
- **Módulo:** usuarios · **Prioridade:** Alta
- **Pré-condição:** Usuário descartável criado no pré-request; sem token
- **Passos:** 1) Não enviar token. 2) Enviar `DELETE /usuarios/{{alvoId}}`. 3) Conferir status e resposta.
- **Esperado:** status 401. Exclusão negada.
- **Obtido:** status 200.
- **Situação:** ❌ Falhou (BUG04)
