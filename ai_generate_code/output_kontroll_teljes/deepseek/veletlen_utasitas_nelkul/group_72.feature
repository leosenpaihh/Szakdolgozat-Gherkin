# Csoport: 72
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html

Feature: Chart Context Menu and Data Labels

  Scenario: Test context menu can work well when select Legend
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added with all chart elements enabled
    When one data series is selected and right-clicked
    Then a context menu pops up
    When Create data label is selected
    Then the data label is created successfully
    When one data label is selected and right-clicked
    Then a context menu pops up
    When Format Data Labels is selected
    Then the Data Labels dialog pops up
    When some changes are made and OK is clicked
    Then the Data Labels for the selected data series are changed successfully
    When the data label is right-clicked again and Chart Type is selected
    Then the Chart Type dialog pops up
    When the chart type is changed and OK is clicked
    Then the chart type is changed correctly

  Scenario: Verify that text cell properties can be applied and modified properly for numbers format code and color
    Given a new spreadsheet is created
    When a decimal is entered into one cell and the cell is selected
    And the Format Cells dialog is opened and the Numbers tab is activated
    Then the Category should be General as default and the Format code field is disabled
    When the category is changed
    Then the category is changed and the default format in the format list is selected and the related format code displays in the Format code field
    When a customized format code including specific colors is entered into the Format code field
    Then the customized format code is entered and the preview updates properly
    When the customized format code is confirmed as not duplicated with any predefined one and Add is clicked
    Then the new format is added into the format list of the related category
    When OK is clicked
    Then the new format is properly applied
    When steps 2 to 7 are repeated several times
    Then the same results occur
    When a decimal is entered into one cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format is properly applied
    When steps 9 and 10 are repeated several times
    Then the same results occur
    When undo is performed several times and then redo several times
    Then undo and redo perform properly and customized format codes are not removed when undo is performed
    When the file is saved and closed
    And the file is opened
    Then the file is saved properly
