# Csoport: 32
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Spreadsheet and Presentation Functionality Verification

Background:
  Given a new spreadsheet document is created

Scenario Outline: Verify customized number format codes
  Given a decimal number is entered in a cell
  When I open the Format Cells dialog and navigate to the Numbers tab
  And I change the category
  And I enter a format code "<format_code>" in the Format code field
  And I add the format code to the list and click OK
  Then the cell content should be displayed as "<expected_result>"

  Examples:
    | format_code | expected_result |
    | ####.#;-000.0 | 3456.8 |
    | #.000 | 9.900 |
    | #.0# | 3.0 |
    | # ???/??? | 5 3/4 |
    | #.##;(0.##);0.0 | .5 |

Scenario: Verify undo and redo for customized number formats
  Given a customized number format is applied to a cell
  When I perform undo several times
  And I perform redo several times
  Then the customized format code should be preserved

Scenario: Verify Shape Out Direction Diamond Shape Effect in Impress
  Given a sample PowerPoint document with Diamond Shape animation
  When I open the document in AOO Impress
  And I play the animation
  Then the animation effect should match the original PowerPoint document

Scenario: Verify multi-level sorting criteria
  Given a spreadsheet with data
  When I open the Sort dialog
  And I sort by an item in Ascending order
  Then the data should be sorted by the selected item Ascending
  When I sort again by a different item in Descending order
  Then the data should be sorted first by the first item Ascending and second by the second item Descending
  And Undo and Redo operations should work correctly

Scenario: Verify chart data and type refresh
  Given a chart is created in a document
  When I modify the chart data
  Then the chart should refresh correctly
  When I change the chart type
  Then the chart type should update correctly
  And Undo and Redo operations should function correctly for all modifications
