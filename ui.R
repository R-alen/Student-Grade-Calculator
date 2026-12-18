library(shiny)

ui <- fluidPage(
  titlePanel("Student Grade Calculator"),
  
  sidebarLayout(
    sidebarPanel(
      h3("Enter Student Marks"),
      
      textInput("student", "Student Name:", "Student"),
      
      numericInput("mark1", "Subject 1 Marks:", 0, min = 0, max = 100),
      numericInput("mark2", "Subject 2 Marks:", 0, min = 0, max = 100),
      numericInput("mark3", "Subject 3 Marks:", 0, min = 0, max = 100),
      
      helpText("Enter marks between 0 and 100.")
    ),
    
    mainPanel(
      h3("Student Result"),
      textOutput("student_name"),
      textOutput("total"),
      textOutput("percentage"),
      textOutput("grade"),
      textOutput("status"),
      
      hr(),
      h4("How to use this application"),
      p("Enter the student's name and marks in all three subjects."),
      p("The application automatically calculates the total, percentage, grade, and pass or fail status."),
      p("A student must score at least 33 marks in every subject to pass.")
    )
  )
)
