# IEE045 — Introdução à Programação em R

**Do raciocínio algorítmico à autonomia computacional**  
Prof. José Clelto Barros Gomes · Universidade Federal do Amazonas · 2027

## Entrega 1 — estrutura definitiva e primeiro capítulo completo

Esta entrega inaugura o projeto autoral do livro. Inclui os elementos pré-textuais completos, o percurso de 16 capítulos, o Capítulo 1 integral, referências e material reservado ao professor. Os capítulos futuros estão organizados como roteiros em planejamento/ e devem ser escritos gradualmente. Não há páginas vazias na versão publicada.

A pasta docs/ contém a versão HTML efetivamente renderizada. Os laboratórios usam R através de webR/Quarto Live. A aplicação Shinylive do piloto anterior foi preservada para o capítulo de repetição; não é necessária para compilar esta entrega.

## Abrir e compilar no RStudio

1. Extraia o ZIP inteiro. Abra IEE045_Livro_R.Rproj.
2. Use R, RStudio Desktop e Quarto. Esta versão foi renderizada com **Quarto 1.8.27** e inclui as extensões em _extensions/. Não as reinstale sem necessidade. Para esta entrega, não é necessário instalar o pacote shinylive, pois a aplicação experimental não é publicada.
3. No Terminal do RStudio, na raiz do projeto, execute:

   ```bash
   quarto --version
   quarto render
   quarto preview
   ```

4. Abra a URL localhost impressa pelo Quarto, preferencialmente em navegador atual. Não abra o HTML pelo sistema de arquivos para testar os editores, pois webR precisa de uma origem web.
5. Para verificar os corretores em R, execute no Console:

   ```r
   source("scripts/validar-capitulo-01.R")
   ```

A leitura de oito páginas compiladas já está disponível em docs/. A versão interativa pode depender da conexão com a internet para carregar webR e componentes remotos. As fontes Source Serif 4 e JetBrains Mono são fornecidas localmente na pasta fonts/ (subconjunto latino, licenças incluídas); o CSS prevê Georgia e Consolas/monospace como alternativas. Nenhuma IA realiza os cálculos ou as correções.

## Testar as atividades

Abra o capítulo 1. Execute o primeiro editor (12 + 5), que deve retornar 17. Repita após alteração. O segundo editor deve exibir 35; o terceiro, 35 e 45; o quarto contém deliberadamente um erro de nome. Nos três exercícios, tente uma solução incorreta, consulte as dicas e depois escreva sua solução. Nos exercícios 1 e 2, o retorno numérico esperado é 40 e 32; o exercício 3 requer o objeto media_temp com valor 31 e a apresentação do seu valor no final.

Os corretores verificam resultados e existência de objeto em um exercício. As regras pedagógicas (por exemplo, construir a expressão sem mean()) não são impostas automaticamente; o aluno deve demonstrar seu raciocínio.

## Publicar no GitHub Pages

A configuração usa output-dir: docs. Após a renderização e a verificação, publique a pasta docs inteira, incluindo site_libs e .nojekyll. Em Settings > Pages, escolha Deploy from a branch, main (ou a branch utilizada) e /docs.

Se quiser manter o gabarito reservado, publique somente os artefatos de docs/ em repositório separado; não publique o ZIP de fontes com a pasta professor/. No navegador, os próprios corretores podem ser inspecionados. Nenhuma avaliação oficial deve depender de segredo do código HTML.

A publicação ainda precisa ser validada no endereço HTTPS de destino. Documentação: https://quarto.org/docs/publishing/github-pages.html

## Estrutura

- _quarto.yml: configuração e ordem de capítulos publicados.
- index.qmd, prefacio.qmd, disciplina.qmd, como-estudar.qmd, autonomia-ia.qmd e percurso.qmd: elementos iniciais.
- 01-ambiente-r.qmd: capítulo 1 completo.
- referencias.qmd e referencias.bib: bibliografia.
- styles.css: identidade visual acadêmica e blocos pedagógicos.
- planejamento/: roteiros para capítulos 2 a 16, excluídos da publicação.
- rascunhos/: material do protótipo anterior, excluído da publicação.
- professor/: proposta de aula, gabaritos e aplicativo experimental.
- scripts/: script de exemplo e testes em R.
- docs/: HTML integral renderizado; atualize com quarto render.
- TESTES.md: resultados efetivamente verificados.

## Desenvolver o próximo capítulo

Use como ponto de partida planejamento/02-primeiros-passos.qmd, movendo o arquivo para a raiz somente quando estiver pronto para publicar. Adicione sua referência em book.chapters na Parte I do _quarto.yml. Reutilize os blocos didáticos do capítulo 1. Não publique roteiros incompletos.

A versão HTML é o formato desta entrega. Futuramente, uma configuração PDF deverá substituir os laboratórios interativos por atividades com códigos e instruções de execução local.

Para retomar Shinylive no futuro, instale `install.packages(c("shiny", "shinylive"))` e valide o filtro e os assets antes de incorporar os rascunhos. O script professor/app-prototipo.R pode ser executado localmente com source("professor/app-prototipo.R") no Console R (ou executando a última chamada shinyApp). Para a incorporação web, será necessário validar o aplicativo no navegador e na publicação HTTPS.
