
# 🐞 Relatório de Bugs — E-commerce SauceDemo

## BUG-001: Imagens de produtos incorretas (exibindo foto de cachorro)
* **Ambiente:** Windows 11 / Brave 1.101.63 (Versão oficial) 64 bits
* **Perfil Utilizado:** `problem_user`
* **Severidade:** Média | **Prioridade:** Alta
* **Descrição:** Ao realizar login com o perfil `problem_user`, todas as imagens do catálogo são substituídas pela foto de um cachorro, não correspondendo aos produtos anunciados.
* **Passos para Reproduzir:**
  1. Acessar `https://www.saucedemo.com`.
  2. Realizar login com usuário `problem_user` e senha `secret_sauce`.
  3. Observar as imagens exibidas na vitrine de produtos.
* **Resultado Atual:** Todos os 6 itens exibem a mesma foto de um cachorro (`sl-404.jpg`).
* **Resultado Esperado:** Cada card deve exibir a fotografia real correspondente ao produto (mochila, camiseta, lanterna, etc.).
* **Evidência:** https://jam.dev/c/0ded700b-cec1-4b96-940a-d48a5939a880
---

## BUG-002: Botão "Remove" não funciona na vitrine de produtos
* **Ambiente:** Windows 11 / Brave 1.101.63 (Versão oficial) 64 bits
* **Perfil Utilizado:** `problem_user`
* **Severidade:** Alta | **Prioridade:** Alta
* **Descrição:** Após adicionar um produto ao carrinho pela tela inicial, o botão muda para "Remove", porém ao clicar nele o item não é removido do carrinho.
* **Passos para Reproduzir:**
  1. Logar com `problem_user`.
  2. Clicar em **Add to cart** no item *Sauce Labs Backpack* (o contador do carrinho muda para `1`).
  3. Clicar no botão **Remove** do mesmo item na vitrine.
* **Resultado Atual:** O botão permanece como "Remove" e o item continua preso no carrinho.
* **Resultado Esperado:** O item deve ser removido do carrinho, o contador deve diminuir e o botão deve retornar para "Add to cart".
* **Evidência:** https://jam.dev/c/400e30f2-b31e-4ebf-b7ed-dbb3565ae46e

## BUG-003: Campo "Last Name" sobrescreve o campo "First Name" no Checkout
* **Ambiente:** Windows 11 / Brave 1.101.63 (Versão oficial) 64 bits
* **Perfil Utilizado:** `problem_user`
* **Severidade:** Crítica (Bloqueante) | **Prioridade:** Alta
* **Descrição:** Na etapa de informações do checkout, ao digitar qualquer caractere no campo *Last Name*, o texto é inserido dentro do campo *First Name* (substituindo o que estava lá), impedindo o usuário de avançar na compra.
* **Passos para Reproduzir:**
  1. Logar com `problem_user` e adicionar 1 item ao carrinho.
  2. Acessar o carrinho e clicar em **Checkout**.
  3. Preencher *First Name* com "Cauê".
  4. Tentar preencher *Last Name* com "Silva".
* **Resultado Atual:** O campo *Last Name* permanece vazio e o campo *First Name* passa a exibir "Silva". Ao clicar em *Continue*, surge o erro *"Error: Last Name is required"*.
* **Resultado Esperado:** Cada campo deve armazenar independentemente o valor digitado pelo usuário.
* **Evidência:** https://jam.dev/c/a1e8838e-e0c2-4375-a6b0-b1b27cd57c64

---

## BUG-004: Sistema permite finalizar compra com o carrinho vazio
* **Ambiente:** Windows 11 / Brave 1.101.63 (Versão oficial) 64 bits
* **Perfil Utilizado:** `standard_user`
* **Severidade:** Média | **Prioridade:** Média
* **Descrição:** Mesmo utilizando o usuário padrão sem falhas simuladas, a aplicação permite que o cliente avance pelo fluxo de checkout e finalize um pedido com valor `$0.00` e zero itens no carrinho.
* **Passos para Reproduzir:**
  1. Logar com `standard_user`.
  2. Sem adicionar nenhum produto, clicar no ícone do carrinho no canto superior direito.
  3. Clicar em **Checkout**, preencher Nome, Sobrenome e CEP válidos e clicar em **Continue**.
  4. Clicar em **Finish**.
* **Resultado Atual:** O sistema conclui o pedido e exibe a mensagem *"Thank you for your order!"*.
* **Resultado Esperado:** O botão **Checkout** deveria estar desabilitado quando o carrinho estiver vazio, ou o sistema deveria exibir uma mensagem impedindo o avanço sem itens selecionados.
* **Evidência:** https://jam.dev/c/6cbcad51-c8cb-4972-96f3-0248f22b9197
