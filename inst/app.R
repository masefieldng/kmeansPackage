library(shiny)
library(kmeansPackage)

ui <- fluidPage(
  titlePanel("k-means clustering"),

  sidebarLayout(
    sidebarPanel(
      selectInput('xcol', 'X Variable', names(iris)),
      selectInput('ycol', 'Y Variable', names(iris),
                  selected = names(iris)[[2]]),
      numericInput('clusters', 'Cluster count', 3,
                   min = 1, max = 9)
    ),

    mainPanel(
      plotOutput('plot1')
    )
  )
)

server <- function(input, output, session) {

  selectedData <- reactive({
    iris[, c(input$xcol, input$ycol)]
  })

  clusters <- reactive({
    run_kmeans(selectedData(), input$clusters)
  })

  output$plot1 <- renderPlot({
    plot_kmeans(selectedData(), clusters())
  })
}

shinyApp(ui = ui, server = server)
