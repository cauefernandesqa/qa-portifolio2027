# language: pt
Funcionalidade: Produtos

  @CT09
  Cenário: Cadastrar produto como administrador
    Dado a pré-condição "Token de administrador"
    Quando envio POST para "/produtos"
    """json
    {"nome": "Produto {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
    """
    Então o status da resposta deve ser 201
    E o resultado esperado é "Produto criado"

  @CT10
  Cenário: Impedir cadastro sem token
    Dado a pré-condição "Nenhum token enviado"
    Quando envio POST para "/produtos"
    """json
    {"nome": "SemToken {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
    """
    Então o status da resposta deve ser 401
    E o resultado esperado é "Acesso negado"

  @CT11
  Cenário: Impedir cadastro por usuário comum
    Dado a pré-condição "Token de usuário comum"
    Quando envio POST para "/produtos"
    """json
    {"nome": "Comum {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
    """
    Então o status da resposta deve ser 403
    E o resultado esperado é "Acesso proibido"

  @CT12
  Cenário: Impedir nome de produto duplicado
    Dado a pré-condição "Produto do CT09 cadastrado"
    Quando envio POST para "/produtos"
    """json
    {"nome": "Produto {{run}}", "preco": 150, "descricao": "Produto de teste", "quantidade": 10}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Cadastro recusado"

  @CT13
  Cenário: Recusar preço negativo
    Dado a pré-condição "Token de administrador"
    Quando envio POST para "/produtos"
    """json
    {"nome": "Negativo {{run}}", "preco": -1, "descricao": "Produto de teste", "quantidade": 10}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Erro no campo preco"

  @CT14
  Cenário: Validar contrato da listagem
    Dado a pré-condição "Ao menos um produto cadastrado"
    Quando envio GET para "/produtos"
    Então o status da resposta deve ser 200
    E o resultado esperado é "Resposta conforme o schema"
