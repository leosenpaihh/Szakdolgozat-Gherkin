# Csoport: 191
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation Testing

  Background: 
    Given the user has opened the appropriate application
  
  Scenario Outline: Create chart of type <ChartType> in <Application>
    When the user starts <Application> document
    And the user creates a <ChartType> chart in <Application> with default settings
    And the user saves the document and opens it again
    Then the charts should show up with no change

  Examples:
    | ChartType            | Application |
    | all Type            | Writer      |
    | 3D Type             | Writer      |
    | stack series and smooth lines | Impress     |
