# Csoport: 32
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Cell Properties Number Format
  Scenario: Verify custom number format codes with decimal places
    Given a new spreadsheet is created
    When I enter a decimal value into a cell and select it
    And I open the Format Cells dialog and navigate to the Numbers tab
    Then the Category should be General by default and the Format code field should be disabled
    When I change the category
    Then the category is changed and the default format code is displayed
    When I enter a custom format code using #, 0, or ? into the Format code field
    Then the preview field updates correctly
    When I ensure the custom code is not a duplicate and click Add
    And I click OK
    Then the new format is applied to the cell
    When I perform undo and redo operations
    Then the undo and redo should perform properly without removing custom format codes
    When I save and close the file
    And I open the file again
    Then the file should be saved properly

Feature: OOXML Animation Support
  Scenario: Check Shape Out Direction Diamond Shape Effect compatibility
    Given I have a sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx
    When I open the document in AOO
    Then it should be opened successfully
    When I play the presentation
    Then the animation effect should be the same as in MS PowerPoint

Feature: Data Sorting
  Scenario: Verify sorting with secondary criteria
    Given a new spreadsheet document is created
    When I input data and open the Data Sort dialog
    And I select an item in Sort by list with Ascending order and click OK
    Then the data is sorted by the selected item ascending
    When I perform undo and redo multiple times
    Then the operations should work correctly
    When I save and close the document
    And I reopen the document and select the data
    And I open the Sort dialog
    And I select an item in Then by list with Descending order and click OK
    Then the data is sorted by the first item ascending and the second item descending

Feature: Chart Refresh
  Scenario: Verify chart data and type modification
    Given I have created a chart in a Text Document
    When I double click the chart and select chart data
    And I modify the data and click OK
    Then the chart is refreshed correctly
    When I perform undo and redo
    Then the changes are reverted and applied correctly
    When I enter edit mode and change the chart type
    Then the chart type changes correctly
    When I perform undo and redo
    Then the changes are reverted and applied correctly
    When I change the chart category
    Then the chart updates correctly
