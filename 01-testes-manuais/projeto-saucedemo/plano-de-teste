# 📋 Plano de Testes — E-commerce SauceDemo

## 1. Introdução e Objetivo
Este documento define a estratégia, o escopo, os recursos e os critérios utilizados para validar as funcionalidades críticas da aplicação web **SauceDemo** (`https://www.saucedemo.com`), garantindo que o fluxo principal de compra funcione conforme o esperado e identificando falhas de comportamento, usabilidade e regras de negócio.

---

## 2. Escopo dos Testes

### 2.1. Dentro do Escopo (O que será testado)
* **Autenticação:** Login com credenciais válidas, usuário bloqueado (`locked_out_user`) e perfis com comportamento anômalo (`problem_user`).
* **Vitrine de Produtos:** Visualização do catálogo, integridade das imagens, ordenação por nome (A-Z / Z-A) e por preço (menor para maior / maior para menor).
* **Carrinho de Compras:** Adição e remoção de itens pela vitrine e pela página interna do carrinho, além da atualização do contador de itens.
* **Fluxo de Checkout:** Validação de campos obrigatórios (*First Name*, *Last Name*, *Postal Code*), cálculo de subtotal/impostos e finalização do pedido.

### 2.2. Fora do Escopo (O que não será testado)
* Testes de carga, estresse e performance em alto volume.
* Testes de segurança avançada (SQL Injection, XSS, penetração).
* Integração com gateways reais de pagamento (o ambiente utiliza simulação estática).

---

## 3. Ambiente e Ferramentas
* **Aplicação Alvo:** SauceDemo Web (`https://www.saucedemo.com`)
* **Sistema Operacional:** Windows 11
* **Navegadores:** Google Chrome (versão atual) e Microsoft Edge
* **Ferramentas de Apoio:** GitHub (documentação e versionamento) e captura de tela/GIF para evidências.

---

## 4. Tipos e Técnicas de Teste Aplicados
* **Testes Funcionais (Caixa-Preta):** Validação das entradas e saídas esperadas em cada etapa do fluxo.
* **Testes Negativos:** Tentativas de login inválido, avanço no checkout com campos vazios e checkout sem itens no carrinho.
* **Testes Exploratórios:** Navegação livre com diferentes perfis de usuário (`standard_user` vs. `problem_user`) para identificar inconsistências visuais e funcionais.

---

## 5. Critérios de Entrada e Saída

* **Critérios de Entrada:** Aplicação acessível via navegador e massas de dados (usuários padrão e de teste) disponíveis na tela inicial.
* **Critérios de Saída:**
  * 100% dos casos de teste planejados executados.
  * Todos os defeitos encontrados devidamente documentados no arquivo `relatorio-de-bugs.md` com passos de reprodução e evidências visuais.

---

## 6. Riscos e Mitigações
* **Risco:** Como a aplicação é um ambiente público de demonstração, os dados de sessão são resetados ao limpar o cache ou recarregar determinados estados.
* **Mitigação:** Documentar cada execução de forma isolada e registrar evidências em imagem/GIF no momento exato da ocorrência do defeito.
