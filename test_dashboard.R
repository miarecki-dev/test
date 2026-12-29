library(shiny)

data <- read.csv("sample_data.csv") # adding a comment

# this is what makes the UI 
ui <- fluidPage(
  titlePanel("Sample RSR Dashboard"),
  sidebarLayout(
    sidebarPanel(
      selectInput("year", "Select year",
                  choices = sort(unique(data$year)))
    ),
    mainPanel(
      h3(textOutput("total")),
      plotOutput("plot"),
      tableOutput("table")
    )
  )
)

# here is where the server starts
server <- function(input, output) { 

  filtered <- reactive({
    subset(data, year == as.integer(input$year))
  })

  output$total <- renderText({
    paste("Total participants:", sum(filtered()$participants))
  })

  output$plot <- renderPlot({
    barplot(filtered()$participants,
            names.arg = filtered()$city,
            col = "steelblue",
            ylab = "Participants")
  })

  output$table <- renderTable({
    filtered()
  })
}

shinyApp(ui, server)
