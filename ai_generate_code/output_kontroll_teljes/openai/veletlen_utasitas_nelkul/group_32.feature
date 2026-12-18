# Csoport: 32
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Text Cell Properties and Formatting

  Background:
    Given a spreadsheet application is open

  Scenario: Verify text cell properties can be applied/modified for number format codes
    When a new spreadsheet is created
    Then a new spreadsheet is created
    When a decimal is entered into one cell, then the cell is selected
    And the 'Format Cells' dialog is opened and the Numbers tab is activated
    Then the category should be General as default, and Format code field is disabled
    When the category is changed
    Then the category is changed, default format in format list is selected, and related format code displays in Format code field
    When a format code (using #/0/?) is entered into the Format code field
    Then the customized format code is entered, and preview in preview field should update properly
    When the customized format code is checked for duplication with any pre-defined one, and the Add button is clicked
    Then a new format is added into format list of related category
    When the OK button is clicked
    Then the new format should be properly applied
    When steps 2 to 7 are repeated several times
    Then the same result is noted
    When a decimal is entered into one cell, then the cell is selected
    And a customized format is applied via dialog
    Then the specific format should be properly applied
    When steps 9 and 10 are repeated several times
    Then the same result is noted
    When undo is performed several times, then redo is performed several times
    Then undo and redo should perform properly, and customized format codes should not be removed when performing undo
    When the file is saved and closed
    Then the file should be saved properly

Feature: Animation Support in Shape Effects

  Background:
    Given a sample document is available for testing

  Scenario: Verify Extrance Animation Effect for Shape Out Direction Diamond Shape
    When the sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx is opened in MS PowerPoint 2007
    And it is played by the main menu (or F5 is pressed)
    Then the animation effect should be visible
    When the document is opened in AOO
    Then it can be opened successfully
    When the document is played by the main menu (or F5 is pressed)
    Then it displays the same animation between MS PowerPoint and AOO Impress

Feature: Sort Criteria Functionality

  Background:
    Given an application is launched 

  Scenario: Verify sorting criteria functionality
    When a new spreadsheet document is created
    Then the document is created successfully
    When some data is entered and the Data menu is clicked, then Sort is selected
    Then the sort dialog pops up
    When an item is selected in the 'Sort by' list and 'Ascending' is chosen, then the OK button is clicked
    Then the data should be sorted by the selected item in ascending order
    When undo and redo operations are performed several times
    Then the operations should work correctly
    When the document is saved and closed
    And re-opened, then the data is selected and the Data menu is clicked, then Sort is selected again
    When another item in the 'Then by' list is selected and 'Descending' is chosen, then the OK button is clicked
    Then the data should be sorted first by the selected item in ascending order and second by the selected item in descending order

Feature: Chart Refresh Functionality

  Background:
    Given a text document is open

  Scenario: Verify chart refresh functionality
    When a chart is created in the text document by clicking 'Insert->Object->Chart'
    Then the chart is created correctly
    When the chart is double-clicked and chart data is selected from the context menu
    Then the chart data dialog should pop up
    When the data is modified, such as inserting or deleting a row, then OK is clicked
    Then the chart should be refreshed correctly
    When undo is pressed
    Then it should undo correctly
    When redo is pressed
    Then it should redo correctly
    When the chart is double-clicked to enter edit mode
    Then the user can select chart type from the context menu
    When the chart type is changed among the same type but a different chart
    Then the chart should change correctly
    When undo is pressed 
    Then it should undo correctly
    When redo is pressed
    Then it should redo correctly
    When steps 5 to 8 are repeated but a different chart category is selected
    Then the result should be correct
