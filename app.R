library(shiny)

#' launches the exampleApp
#'
#' @return shiny application object
#' @importFrom shiny shinyApp
#' @export
run_app <- function() {
  shiny::shinyApp(ui = ui, server = server)
}

#' ui
#' @importFrom shiny fluidPage fluidRow titlePanel h1 mainPanel textInput textOutput
ui <- fluidPage(
  shiny::fluidRow(
    shiny::titlePanel(
      shiny::h1("Hello, World!")
    ),
    shiny::mainPanel(
      shiny::textInput("name", "name"),
      shiny::textOutput("name")
    )
  )
)

#' server
#'
#' @importFrom shiny renderText
#' @param input input
#' @param output output
#' @param session session
server <- function(input, output, session) {
  output$name <- shiny::renderText(input$name)
}
