# Validação da revisão dos capítulos 1 e 2

- Quarto 1.8.27 gerou as nove páginas do livro. A verificação de arquivos locais e âncoras internas em HTML não encontrou referências ausentes. As pastas de gabaritos, testes e rascunhos não foram incluídas em docs/.
- R 4.6.2 executou os 12 laboratórios livres. O quarto laboratório do capítulo 1 provocou o erro de nome previsto. Os scripts de validação reproduziram 19 casos no capítulo 1 e 51 no capítulo 2. Os dois gabaritos em R e os três cenários do desafio final foram executados.
- Chromium em servidor HTTP local executou as 11 soluções de referência em webR. Foram testadas a rejeição de duas respostas fixas e da média de médias sem ponderação, a aceitação de uma leitura fora do intervalo com expressão correta, as duas dicas do primeiro exercício de cada capítulo e os botões do teste de mesa. A tipografia observada em tela de 1440 px foi Source Serif 4, 21 px e entrelinha de 31,5 px.
- Após ajustes de CSS, as duas páginas em janela de 390 px ficaram com largura de documento de 390 px. É uma simulação de tela, sem teste em aparelho físico.
- A edição HTML de leitura foi aberta no Chromium, incluindo navegação local, expansão de dica e avanço do teste de mesa. Não executa R.
- Não houve publicação no GitHub Pages nem teste da interface do RStudio em Windows. O webR requer acesso à rede na primeira carga. Não houve teste de todas as respostas possíveis ou de todos os serviços externos.

Para repetir os testes locais, execute os dois scripts validar-capitulo-01.R e validar-capitulo-02.R da pasta scripts a partir da raiz do projeto. O histórico anterior está reservado em professor/.
