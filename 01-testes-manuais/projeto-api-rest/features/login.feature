# language: pt
Funcionalidade: Login

  @CT06
  Cenário: Login com credenciais válidas
    Dado a pré-condição "Usuário do CT01 cadastrado"
    Quando envio POST para "/login"
    """json
    {"email": "admin_{{run}}@qa.com", "password": "Senha@123"}
    """
    Então o status da resposta deve ser 200
    E o resultado esperado é "Token Bearer retornado"

  @CT07
  Cenário: Recusar senha incorreta
    Dado a pré-condição "Usuário do CT01 cadastrado"
    Quando envio POST para "/login"
    """json
    {"email": "admin_{{run}}@qa.com", "password": "errada"}
    """
    Então o status da resposta deve ser 401
    E o resultado esperado é "Acesso negado"

  @CT08
  Cenário: Login do usuário comum
    Dado a pré-condição "Usuário do CT02 cadastrado"
    Quando envio POST para "/login"
    """json
    {"email": "comum_{{run}}@qa.com", "password": "Senha@123"}
    """
    Então o status da resposta deve ser 200
    E o resultado esperado é "Token Bearer retornado"
