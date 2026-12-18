library(shiny)

server <- function(input, output) {
  
  total_marks <- reactive({
    input$mark1 + input$mark2 + input$mark3
  })
  
  percentage <- reactive({
    total_marks() / 300 * 100
  })
  
  output$student_name <- renderText({
    paste("Student Name:", input$student)
  })
  
  output$total <- renderText({
    paste("Total Marks:", total_marks(), "/ 300")
  })
  
  output$percentage <- renderText({
    paste("Percentage:", round(percentage(), 2), "%")
  })
  
  output$grade <- renderText({
    p <- percentage()
    
    grade <- if (p >= 80) {
      "A"
    } else if (p >= 60) {
      "B"
    } else if (p >= 45) {
      "C"
    } else if (p >= 33) {
      "D"
    } else {
      "F"
    }
    
    paste("Grade:", grade)
  })
  
  output$status <- renderText({
    if (input$mark1 >= 33 &&
        input$mark2 >= 33 &&
        input$mark3 >= 33) {
      "Result: PASS"
    } else {
      "Result: FAIL"
    }
  })
}
