# Csoport: 70
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html

Feature: Create Column Chart and Font Effect Animation in AOO

Background:
  Given the AOO application is launched

Scenario: Create a Column Chart
  Given a SC document is created
  When some data is input in several columns and rows
  And the data is selected
  And from the menu "Insert - Chart" the "Finish" button is clicked
  Then a default Normal Column chart is created
  When the chart is double-clicked
  Then the chart is in edit mode
  When the Chart Type is changed from "Column Stacked" to "Percent Stacked"
  Then the chart type is changed
  When the "3D Look" is checked in the Chart Type dialog
  And "Simple" is selected for the Shape option
  And "Box" is chosen
  Then the chart type is "Simple Box"
  When the previous step is repeated with "Cylinder"
  Then the chart type is "Simple Cylinder"
  When the previous step is repeated with "Cone"
  Then the chart type is "Simple Cone"
  When the previous step is repeated with "Pyramid"
  Then the chart type is "Simple Pyramid"

Scenario: Check Font Effect in AOO
  Given the sample document FFCMS2007FFCSD_Animation_10.pptx is opened in MS PowerPoint 2007
  When the document is played from the main menu
  Then the animation effect is displayed
  When the same document is opened in AOO
  Then it can be opened successfully
  When the document is played in AOO
  Then it displays the same animation effect as in MS PowerPoint
