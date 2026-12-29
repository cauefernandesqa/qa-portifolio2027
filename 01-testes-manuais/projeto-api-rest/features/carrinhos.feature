# language: pt
Funcionalidade: Carrinhos

  @CT15
  Cenário: Criar carrinho
    Dado a pré-condição "Produto do CT09 com estoque 10"
    Quando envio POST para "/carrinhos"
    """json
    {"produtos": [{"idProduto": "{{produtoId}}", "quantidade": 2}]}
    """
    Então o status da resposta deve ser 201
    E o resultado esperado é "Carrinho criado"

  @CT16
  Cenário: Baixar estoque após criar carrinho
    Dado a pré-condição "Carrinho do CT15 criado"
    Quando envio GET para "/produtos/{{produtoId}}"
    Então o status da resposta deve ser 200
    E o resultado esperado é "Estoque passa de 10 para 8"

  @CT17
  Cenário: Impedir segundo carrinho
    Dado a pré-condição "Usuário já possui carrinho"
    Quando envio POST para "/carrinhos"
    """json
    {"produtos": [{"idProduto": "{{produtoId}}", "quantidade": 1}]}
    """
    Então o status da resposta deve ser 400
    E o resultado esperado é "Criação recusada"

  @CT18
  Cenário: Impedir excluir produto em carrinho
    Dado a pré-condição "Produto presente em carrinho"
    Quando envio DELETE para "/produtos/{{produtoId}}"
    Então o status da resposta deve ser 400
    E o resultado esperado é "Exclusão recusada"

  @CT19
  Cenário: Cancelar compra
    Dado a pré-condição "Carrinho do CT15 ativo"
    Quando envio DELETE para "/carrinhos/cancelar-compra"
    Então o status da resposta deve ser 200
    E o resultado esperado é "Carrinho removido"

  @CT20
  Cenário: Repor estoque após cancelamento
    Dado a pré-condição "Compra cancelada no CT19"
    Quando envio GET para "/produtos/{{produtoId}}"
    Então o status da resposta deve ser 200
    E o resultado esperado é "Estoque volta para 10"
