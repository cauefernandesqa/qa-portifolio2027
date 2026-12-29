# Plano de Testes — API ServeRest

**Autor:** Cauê Fernandes · **Versão:** 1.0 · **Data:** 28/12/2026

## 1. Objetivo
Validar as regras de negócio, a autenticação, a autorização, o contrato e a integridade de estoque da API ServeRest.

## 2. Escopo
**Dentro:** `/login`, `/usuarios`, `/produtos`, `/carrinhos`.
**Fora:** desempenho, carga, pentest, expiração de token, concorrência, upload de imagem, PUT e conclusão de compra (próxima versão).

## 3. Abordagem
Testes funcionais positivos e negativos, partição de equivalência, contrato (JSON Schema), fluxo ponta a ponta e verificações básicas de segurança. Execução com Postman e Newman.

## 4. Ambiente
ServeRest 3.8.0 local (`http://localhost:3000`), Node.js, Newman. Somente dados fictícios.

## 5. Critérios
- **Entrada:** API no ar e coleção importada.
- **Saída:** 100% dos casos executados e toda falha analisada e registrada.
- **Suspensão:** API indisponível ou login falhando.

## 6. Prioridade, severidade e riscos
| Risco | Mitigação |
|---|---|
| Base pública compartilhada e reiniciada | Executar localmente e gerar dados únicos |
| Dependência entre requisições | Executar a coleção inteira, na ordem |
| Regra não documentada tratada como defeito | Registrar a premissa em cada bug |

## 7. Entregáveis
Plano, cenários BDD, casos de teste, coleção Postman, relatório de bugs e evidências.
