# Csoport: 32
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Text cell properties number format code decimal places
  Scenario: Verify number format codes with placeholders for decimal places
    Given a new spreadsheet is created
    When a decimal is entered into one cell and the cell is selected
    And the Format Cells dialog is opened and the Numbers tab is active
    Then the Category should be General as default
    And the Format code field is disabled
    When the category is changed
    Then the default format in the format list is selected
    And the related format code displays in the Format code field
    When a customized format code using # or 0 or ? is entered into the Format code field
    Then the preview in the preview field should update properly
    When the customized format code is not duplicated with any pre-defined one and the Add button is clicked
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format should be properly applied
    When steps 2 to 7 are repeated several times
    Then the same result should occur each time
    When another decimal is entered into one cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format should be properly applied
    When steps 9 and 10 are repeated several times
    Then the same result should occur each time
    When undo is performed several times and then redo several times
    Then undo and redo should perform properly
    And customized format codes should not be removed when performing undo
    When the file is saved and closed
    And the file is opened
    Then the file should be saved properly

  Scenario: Verify OOXML shape out direction diamond shape effect entrance animation
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx is opened in MS PowerPoint 2007
    When the document is played by main menu or F5
    Then the animation effect is visible
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify sort criteria sort second by
    Given the application is launched and a spreadsheet document is created
    When data is entered and Data then Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the Sort by list and Ascending is chosen and OK is clicked
    Then the data is sorted by the selected item ascending
    When undo and redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is re-opened and the data is selected and Data then Sort is clicked again
    When another item is selected in the Then by list and Descending is chosen and OK is clicked
    Then the data is sorted first by the selected item in step 3 ascending and then sorted second by the selected item in step 7 descending

  Scenario: Verify chart refresh
    Given a chart is created in a text document from the main menu via Insert then Object then Chart
    When a chart type is selected and OK is clicked
    Then the chart is created correctly
    When the chart is double clicked and chart data is selected from the context menu
    Then the chart data dialog pops up
    When the data is modified such as inserting or deleting a row and OK is clicked
    Then the chart is refreshed correctly
    When undo is pressed
    Then it undoes correctly
    When redo is pressed
    Then it redoes correctly
    When the chart is double clicked to enter edit mode
    And chart type is selected from the context menu
    When the chart type is changed among the same type but different chart
    Then the chart can change correctly
    When undo is pressed
    Then it undoes correctly
    When redo is pressed
    Then it redoes correctly
    When steps 5 to 8 are repeated but a different chart category is selected
    Then the result is correct
