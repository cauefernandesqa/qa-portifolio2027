# language: pt
Funcionalidade: Usuários

  @CT01
  Cenário: Cadastrar usuário administrador
    Dado a pré-condição "E-mail ainda não cadastrado"
    Quando envio POST para "/usuarios"
    """json
    {"nome": "QA Teste", "email": "admin_{{run}}@qa.com", "password": "Senha@123", "administrador": "true"}
    """
    Então o status da resposta deve ser 201
    E o resultado esperado é "Cadastro realizado e _id retornado"

  @CT02
  Cenário: Cadastrar usuário comum
    Dado a pré-condição "E-mail ainda não cadastrado"
    Quando envio POST para "/usuarios"
    """json
    {"nome": "QA Teste", "email": "comum_{{run}}@qa.com", "password": "Senha@123", "administrador": "false"}
    """
    Então o status da resposta deve ser 201
    E o resultado esperado é "Cadastro realizado"

  @CT03
  Cenário: Impedir e-mail duplicado
    Dado a pré-condição "Usuário do CT01 cadastrado"
    Quando envio POST para "/usuarios"
    """json
    {"nome": "QA Teste", "email": "admin_{{run}}@qa.com", "password": "Senha@123", "administrador": "true"}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Cadastro recusado"

  @CT04
  Cenário: Validar campos obrigatórios
    Dado a pré-condição "API disponível"
    Quando envio POST para "/usuarios"
    """json
    {}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Erro para cada campo obrigatório"

  @CT05
  Cenário: Recusar e-mail com formato inválido
    Dado a pré-condição "API disponível"
    Quando envio POST para "/usuarios"
    """json
    {"nome": "QA Teste", "email": "email-invalido", "password": "Senha@123", "administrador": "true"}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Erro no campo email"

  @CT21 @BUG01
  Cenário: Impedir e-mail duplicado com maiúsculas
    Dado a pré-condição "Usuário do CT01 cadastrado"
    Quando envio POST para "/usuarios"
    """json
    {"nome": "QA Teste", "email": "ADMIN_{{run}}@QA.COM", "password": "Senha@123", "administrador": "true"}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Cadastro recusado, ignorando maiúsculas"

  @CT22 @BUG02
  Cenário: Recusar nome e senha só com espaços
    Dado a pré-condição "API disponível"
    Quando envio POST para "/usuarios"
    """json
    {"nome": "   ", "email": "espacos_{{run}}@qa.com", "password": "   ", "administrador": "true"}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Cadastro recusado"

  @CT23 @BUG03
  Cenário: Não expor senha na consulta
    Dado a pré-condição "Usuário do CT01 cadastrado; sem token"
    Quando envio GET para "/usuarios?email=admin_{{run}}@qa.com"
    Então o status da resposta deve ser 200
    E o resultado esperado é "Resposta sem o campo password"

  @CT24 @BUG04
  Cenário: Impedir exclusão sem autenticação
    Dado a pré-condição "Usuário descartável criado no pré-request; sem token"
    Quando envio DELETE para "/usuarios/{{alvoId}}"
    Então o status da resposta deve ser 401
    E o resultado esperado é "Exclusão negada"
