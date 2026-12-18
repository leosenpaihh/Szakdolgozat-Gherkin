# Csoport: 72
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html

Feature: Chart Context Menu and Cell Number Format Tests

  Scenario: Test context menu can work well when select Legend
    Given a new sc document with data and a created chart
    And all chart elements are enabled including chart title, grid, and data series
    When a data series is selected and right-clicked
    Then a context menu is displayed
    When Create data label is selected
    Then the data label is created successfully
    When a data label is selected and right-clicked
    Then a context menu is displayed
    When Format Data Labels is selected
    Then the Data Labels dialog is displayed
    When changes are made in the Data Labels dialog and OK is clicked
    Then the data labels for the selected data series are changed successfully
    When the data label is right-clicked again and Chart Type is selected
    Then the Chart Type dialog is displayed
    When the chart type is changed and OK is clicked
    Then the chart type is changed correctly

  Scenario Outline: Verify text cell properties can be applied and modified properly for numbers format code
    Given a new spreadsheet is created
    And a decimal is entered into a cell and the cell is selected
    When the Format Cells dialog is opened and the Numbers tab is activated
    Then Category should be General as default and Format code field is disabled
    When the category is changed
    Then the category is changed and default format in the format list is selected and related format code displays in Format code field
    When a customized format code including specific colors is entered into the Format code field
    Then the customized format code is entered and preview in the preview field updates properly
    When the customized format code is ensured not to be duplicated with any pre-defined one and the Add button is clicked
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format is properly applied
    When steps 2 to 7 are repeated several times
    Then the same result is observed
    When a decimal is entered into one cell and the cell is selected
    And a customized format is applied via the dialog
    Then the specific format is properly applied
    When steps 9 and 10 are repeated several times
    Then the same result is observed
    When undo is performed several times and then redo is performed several times
    Then undo and redo perform properly and customized format codes are not removed on undo
    When the file is saved and closed
    Then the file is saved properly
    When the file is opened
    Then the file should be saved properly

    Examples:
      | format_code | input_value | expected_display |
      | #.00;(RED)-#.00;(BLUE)0.00 | 0.325 | .33 |
      | #.00;(RED)-#.00;(BLUE)0.00 | -1.622 | -1.62 |
      | #.00;(RED)-#.00;(BLUE)0.00 | 0 | 0.00 |
      | ####.#;-000.0 | 3456.78 | 3456.8 |
      | ####.#;-000.0 | 20.02 | 20 |
      | ####.#;-000.0 | -1 | -001.0 |
      | ####.#;-000.0 | -12345.234 | -12345.2 |
      | #.000 | 9.9 | 9.900 |
      | #.000 | 10.2345 | 10.235 |
      | #.0# | 3 | 3.0 |
      | #.0# | 1234.567 | 1234.57 |
      | # ???/??? | 5.75 | 5 3/4 |
      | # ???/??? | 6.3 | 6 3/10 |
      | #.##;(0.##);0.0 | 0.5 | .5 |
      | #.##;(0.##);0.0 | 10.2 | 10.2 |
      | #.##;(0.##);0.0 | -0.5 | (0.5) |
      | #.##;(0.##);0.0 | -3 | (3.) |
      | #.##;(0.##);0.0 | 0 | 0.0 |
