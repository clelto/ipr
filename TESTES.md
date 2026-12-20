# Validação da Entrega 03 · IEE045

## Resultados observados

- Quarto 1.8.27 compilou o livro de dez páginas, incluindo a nova Parte II. Conferência de destinos locais de arquivos e âncoras HTML sem falhas. A página de leitura separada também passou pela verificação.
- R 4.6.2 executou os testes dos capítulos 1 (19 casos), 2 (51) e 3 (64). Para o terceiro capítulo, os testes usam duas soluções, duas versões das entradas e quatro respostas incorretas por exercício. Os corretores também aplicam casos internos adicionais.
- R nativo executou os dez laboratórios do capítulo 3 e conferiu os avisos esperados nos laboratórios 3 e 7, os resultados finais e os quatro cenários do desafio. O roteiro reproduzível está em scripts/validar-capitulo-03.R.
- Em Chromium, servido por HTTP local, o capítulo 3 exibiu 18 editores. Foi executada uma solução correta e uma incorreta em cada um dos oito exercícios. As duas dicas do exercício 1 foram abertas. Os laboratórios livres 1, 3, 7, 9 e 10 também foram executados no navegador.
- A simulação foi conferida com 40 e 80 minutos, nos dois critérios. Avanço, retorno e reinício testados. O componente usa JavaScript com seis fichas fixas. Os editores executam R de verdade via webR.
- Página do capítulo em tela de 1440 px com Source Serif 4, texto de 21 px e entrelinha de 31,5 px. Teste de largura em janela de 390 px sem rolagem horizontal da página. A edição de leitura foi aberta em Chromium e o filtro avançou até a seleção final.

## Limites

Não houve implantação no GitHub Pages, teste da interface do RStudio no Windows ou teste em aparelho móvel físico. A primeira carga dos editores depende de rede. A edição HTML de leitura tem dicas e simulação, sem execução de R. O código de verificação em navegador é inspecionável e não comprova autoria. Mantenha privados os gabaritos e os scripts de validação. O histórico da revisão anterior está em professor/VALIDACAO-PARTE-I.md.
