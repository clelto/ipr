# Registro de validação — entrega 1

18/12/2026 · Projeto IEE045

## Ambiente

- Quarto 1.8.27.
- R 4.6.2 nativo, usado nos testes dos corretores.
- Quarto Live 0.1.3-dev (extensão distribuída com o livro).
- Shinylive 0.2.0 (preservada para capítulos futuros, não acionada nesta edição).
- Chromium headless, via servidor local HTTP e conexão de rede ao runtime webR.

## Verificações

| Item | Resultado |
|---|---|
| Compilação integral dos oito documentos publicados | OK; quarto render criou docs/index.html e sete páginas adicionais |
| Navegação e referências locais | OK; verificação automatizada dos links para arquivos locais das oito páginas HTML |
| Capítulo 1 — editores e dicas | OK; sete células de editor e seis dicas vinculadas geradas no HTML |
| Correção automática | OK; 12 casos avaliados no R nativo, incluindo respostas incorretas, NA, vetor inválido e objeto ausente; adicionalmente cinco cálculos numéricos testados |
| Gabarito e rascunhos excluídos do HTML | OK; pastas professor, scripts, planejamento e rascunhos ausentes de docs/ |
| Fontes e apresentação visual | OK; fontes locais incluídas; Source Serif 4 carregada no Chromium, texto computado de 21px e linha de 31,5px; inspeção de apresentação e editor no navegador |
| webR e retorno de correção no navegador | OK em teste final de integração: editor livre retornou [1] 17; dica revelou orientação; exercício 1 rejeitou 39 e aceitou 40; exercício 2 aceitou 32; exercício 3 aceitou a criação e apresentação do objeto media_temp = 31. |
| Aparência em celular | OK para a página inicial em viewport de 390px: largura do documento 390px, sem rolagem horizontal; não foi executada uma auditoria de todos os capítulos em dispositivos reais |
| GitHub Pages | Configuração preparada para docs/ com .nojekyll; publicação real não realizada |
| Shinylive | Preservado como rascunho do futuro capítulo 7; integração web não revalidada nesta entrega |
| PDF | Fora do escopo desta entrega HTML; os laboratórios interativos precisarão de alternativa estática |

A primeira carga dos editores pode demorar devido aos downloads do runtime webR e de pacotes necessários à extensão. O teste local usou rede disponível; não foi verificada execução totalmente offline. As fontes principais foram incorporadas para reduzir uma dependência externa. Não se afirma que toda resposta possível seja corretamente avaliada: os testes são formativos e não comprovam autoria.

A versão compilada foi incluída no ZIP para facilitar a leitura e publicação. Use um servidor local (quarto preview) para interatividade. Consulte o README para instruções e roteiro de teste.

Referências técnicas: https://r-wasm.github.io/quarto-live/exercises/grading.html ; https://quarto.org/docs/books/ ; https://quarto.org/docs/publishing/github-pages.html
