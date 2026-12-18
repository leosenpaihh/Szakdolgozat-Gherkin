# Csoport: 5
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html

Feature: Chart and data operations in AOO

  Scenario: Create a column chart from existing table data
    Given Launch AOO and create a SW document
    And Create a table with data
    When Select the table and click menu Insert->Object->Chart
    Then the Chart Wizard dialog pops up
    When The data in the table is modified
    Then The chart refreshes correctly

  Scenario: Writer Chart Title Format dialog transparency
    Given Create a chart in a new text document
    When Choose Insert->Titles from the main menu
    Then The Titles dialog appears
    When Enter "This case" in the Y axis field and press OK
    Then The dialog closes correctly
    And Right-click the newly created title
    Then The context menu appears
    When Choose Format Title...
    Then The Y Axis Title dialog appears
    And Choose the Area tab
    And Choose any fill item except none
    And Switch to the Transparency tab
    And Choose the Transparency combo box
    Then The spin box after it is enabled
    When Enter 75% in the spin box and press Reset
    Then The combo box selection restores to No transparency
    When Choose Radial in the Type list
    And Select 15% in Center X
    And Select 30% in Center Y
    And Select 10% in Border
    And Select 50% in Start value
    And Select 0% in End value
    And Press OK
    Then The Y Axis Title dialog closes correctly
    When Choose Format->Format Selection...
    Then The Y Axis Title dialog appears
    When Press Cancel
    Then The Y Axis Title dialog closes correctly

  Scenario: Drag and move data from row and column header bar without losing formulas
    Given Launch application and create a sc document
    And Input data into cells
    And Create some formulas according to the data
    When Drag and move a row with formulas to another position
    Then The selected row is moved to the position correctly
    When Press Ctrl+Z or choose Edit->Undo
    Then Undo move row succeeds
    When Press Ctrl+Y or choose Edit->Redo
    Then Redo move row succeeds
    When Drag and move several rows with formulas to another position
    Then The selected rows are moved to the position correctly
    When Press Ctrl+Z or choose Edit->Undo
    Then Undo move rows succeeds
    When Press Ctrl+Y or choose Edit->Redo
    Then Redo move rows succeeds

  Scenario: Chart context menu Mean Value Line
    Given Create a sc document, input some data, and create a chart
    And Add chart title, grid, and data series
    When Select one data series and right-click
    Then The context menu appears
    When Select Create Mean Value Line
    Then The Mean Value Line is created successfully
    When Select the mean value line and right-click
    Then The context menu appears
    When Select Format Mean Value Line
    Then The Mean Value Line dialog appears
    When Make changes and click OK
    Then Changes are applied to the mean value line successfully
    When Right-click the mean value line and select Data Range
    Then The Data Range dialog appears
    When Make changes and apply them
    Then Changes are applied to the chart successfully
