# language: pt
Funcionalidade: Fluxo de Compra no E-commerce SauceDemo
  Como um cliente autenticado na loja virtual
  Quero pesquisar, adicionar produtos ao carrinho e finalizar a compra
  Para adquirir os itens desejados com sucesso

  Contexto:
    Dado que estou na página de login do SauceDemo

  Cenário: Login realizado com sucesso com usuário padrão
    Quando preencho o campo usuário com "standard_user"
    E preencho o campo senha com "secret_sauce"
    E clico no botão "Login"
    Então devo ser redirecionado para a vitrine de produtos ("/inventory.html")
    E devo visualizar o título "Products"

  Cenário: Tentativa de login com usuário bloqueado
    Quando preencho o campo usuário com "locked_out_user"
    E preencho o campo senha com "secret_sauce"
    E clico no botão "Login"
    Então devo permanecer na página de login
    E devo visualizar a mensagem de erro "Epic sadface: Sorry, this user has been locked out."

  Cenário: Ordenação de produtos por menor preço
    Dado que estou logado com o usuário "standard_user"
    Quando seleciono a opção "Price (low to high)" no filtro de ordenação
    Então o primeiro produto exibido na lista deve ser "Sauce Labs Onesie" no valor de "$7.99"

  Cenário: Fluxo completo de compra (E2E)
    Dado que estou logado com o usuário "standard_user"
    Quando adiciono o produto "Sauce Labs Backpack" ao carrinho
    E acesso o carrinho de compras
    E avanço para o checkout preenchendo Nome "João", Sobrenome "Silva" e CEP "01001-000"
    E confirmo a finalização do pedido
    Então devo visualizar a mensagem de confirmação "Thank you for your order!"
