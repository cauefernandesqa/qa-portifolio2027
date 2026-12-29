# Testes de API — ServeRest

Projeto de QA para a API [ServeRest](https://github.com/ServeRest/ServeRest): plano, BDD, casos de teste, coleção Postman e relatório de bugs.

## Resultado da execução (28/12/2026, ServeRest 3.8.0 local)
| Casos | Passaram | Falharam | Asserções (falhas) |
|---|---|---|---|
| 24 | 20 | 4 | 43 (4) |

As falhas são esperadas enquanto os bugs estiverem abertos.

## Documentos
- [Plano de testes](docs/plano-de-testes.md)
- [Casos de teste](docs/casos-de-teste.md)
- [Relatório de bugs](docs/relatorio-de-bugs.md)
- [Cenários BDD](features/) (documentação, sem step definitions)
- [Coleção Postman](postman/) · [Evidências](evidencias/)

## Como executar
```bash
npm install
npm run api    # terminal 1
npm test       # terminal 2
```
