# Validação da Entrega 04 · IEE045

- Quarto 1.8.27 compilou as onze páginas do livro. Os destinos dos links locais e das âncoras foram conferidos nas onze páginas e no HTML de leitura separado.
- R 4.6.2 executou 198 casos de teste dos corretores dos capítulos 1 a 4, respectivamente 19, 51, 64 e 64. Para o capítulo 4 também foram verificados os 12 laboratórios e os quatro cenários do desafio. Consulte scripts/validar-capitulo-04.R.
- No Chromium, por HTTP local, foram conferidos os 20 editores do capítulo 4, os 12 laboratórios, as duas dicas do primeiro exercício e uma resposta correta e uma incorreta em cada um dos oito exercícios. As duas simulações foram testadas, incluindo os dois preenchimentos e as quatro células do produto.
- Na página do livro, a fonte do texto mediu 21 px com entrelinha de 31,5 px. A largura de tela simulada de 390 px não provocou rolagem horizontal da página.
- No HTML separado, aberto diretamente no Chromium, foram verificadas a abertura de uma dica, as duas simulações e a largura de 390 px. Essa versão exibe os códigos para leitura. A execução de R e a correção automática pertencem à versão do livro servida por HTTP.

## Limites

Não houve publicação no GitHub Pages, execução no RStudio em Windows, teste em telefone físico ou verificação de todos os links externos. Os testes do navegador usaram um ambiente local. As versões anteriores têm registros na pasta professor.
