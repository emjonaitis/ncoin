library(shiny)

ui <- fluidPage(
  headerPanel("N-Sided Coin"),
  sidebarPanel(
    selectizeInput(
      inputId = "selectedChoices",
      label = "Enter Choice Name",
      choices = NULL,
      selected = NULL,
      multiple = TRUE,
      width = "100%",
      options = list(
        'plugins' = list('remove_button'),
        'create' = TRUE,
        'persist' = TRUE
      )
    ),
    actionButton("flip","Flip the coin!")
  ),
  mainPanel(textOutput("caption"))
)

server <- function(input, output, session) {
  #To save dynamic ID
  rv <- reactiveValues()
  
  observeEvent(input$flip, {
    #Select a random ID
    rv$ID <- sample(unique(input$selectedChoices), 1)
    #Update the value of dropdown with random ID selected
    updateSelectizeInput(session, inputId = "ID",
                         label = "Option",
                         choices = levels(factor(input$selectedChoices)), 
                         selected = rv$ID)
  })
  
  output$caption <- renderText({
    number <- length(input$selectedChoices)
    if (number==0) { 
      chosen <- "ASK YOUR MOTHER"
    } else {
      chosen <- rv$ID
    }
    paste0("THE ", number, "-SIDED COIN SAYS: ", chosen)
  })
}

shinyApp(ui = ui, server = server)