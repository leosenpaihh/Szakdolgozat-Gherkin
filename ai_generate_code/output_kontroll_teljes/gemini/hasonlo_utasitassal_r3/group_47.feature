# Csoport: 47
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html

Feature: Create charts in SC document

Background:
Given the application is launched
And a new SC document is created
And data is inputted in several columns and rows
And the data is selected
And "Insert-Chart" is selected from the menu and the "Finish" button is clicked
Then a default Normal Column chart is created

Scenario Outline: Verify chart type modifications and 3D settings
When the chart is double-clicked to enter edit mode
And the chart type is changed to "Percent Stacked"
And the "3D Look" option is checked
And the style is set to "Simple"
And the shape is set to "<shape>"
And the "OK" button is clicked
Then the chart shape should be set to "<expected_shape>"

Examples:
| shape    | expected_shape    |
| Box      | Simple Box        |
| Cylinder | Simple Cylinder   |
| Cone     | Simple Cone       |
| Pyramid  | Simple Pyramid    |
