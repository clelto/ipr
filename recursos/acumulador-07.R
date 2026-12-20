library(shiny)

ui <- fluidPage(
  tags$style(HTML("body{background:#faf9f5;color:#242424;font-family:Georgia,serif;} .well{background:#f0f1ec;} .btn-primary{background:#305b87;border-color:#305b87;} pre{font-size:15px;}")),
  h3("IEE045 · A soma a cada iteração"),
  p("Preveja o próximo valor antes de avançar. Use ponto para decimais."),
  textInput("dados", "Vetor (inteiros ou decimais separados por vírgula)",
            "25, 40, 55"),
  actionButton("anterior", "Anterior"),
  actionButton("proxima", "Próxima iteração", class = "btn-primary"),
  actionButton("reiniciar", "Reiniciar"),
  hr(),
  verbatimTextOutput("estado"),
  plotOutput("grafico", height = "220px"),
  tableOutput("rastro")
)

server <- function(input, output, session) {
  x <- reactive({
    validate(need(!grepl(",[[:space:]]*$",input$dados), "Falta o último número."))
    partes <- strsplit(trimws(input$dados), ",", fixed = TRUE)[[1]]
    v <- suppressWarnings(as.numeric(trimws(partes)))
    validate(need(length(v) >= 1 && length(v) <= 12 &&
                    all(is.finite(v)) && all(abs(v) <= 1e6),
                  "Informe de 1 a 12 números válidos, entre -1 milhão e 1 milhão."))
    v
  })
  passo <- reactiveVal(0L)
  observeEvent(input$dados, passo(0L), ignoreInit = TRUE)
  observeEvent(input$reiniciar, passo(0L), ignoreInit = TRUE)
  observeEvent(input$anterior, passo(max(0L, passo() - 1L)), ignoreInit = TRUE)
  observeEvent(input$proxima, passo(min(length(x()), passo() + 1L)), ignoreInit = TRUE)
  rastro <- reactive({
    v <- x()
    k <- min(passo(), length(v))
    acumulador <- 0
    tabela <- data.frame(i = seq_len(k), elemento = v[seq_len(k)],
                         anterior = numeric(k), soma = numeric(k))
    for (i in seq_len(k)) {
      tabela$anterior[i] <- acumulador
      acumulador <- acumulador + v[i]
      tabela$soma[i] <- acumulador
    }
    tabela
  })
  output$estado <- renderText({
    v <- x()
    t <- rastro()
    k <- nrow(t)
    if (k == 0L) return("Estado inicial: soma = 0")
    paste0("i = ", k, " | x[i] = ", v[k],
           "\nSoma: ", t$anterior[k], " + ", v[k], " = ", t$soma[k],
           if (k == length(v)) "\nFim do laço." else "")
  })
  output$grafico <- renderPlot({
    v <- x()
    k <- nrow(rastro())
    cores <- rep("#d5dce2", length(v))
    if (k > 0) cores[seq_len(k)] <- "#92afc3"
    if (k > 0) cores[k] <- "#305b87"
    par(mar = c(4, 4, 1, 1))
    plot(seq_along(v), v, type = "h", lwd = 5, col = cores,
         xlab = "Posição no vetor", ylab = "Valor",
         xaxt = "n", ylim = range(c(0, v, if (all(v == 0)) 1)))
    axis(1, at = seq_along(v))
    points(seq_along(v), v, pch = 19, col = cores, cex = 1.4)
  })
  output$rastro <- renderTable(rastro(), striped = TRUE, digits = 4)
}
shinyApp(ui, server)
