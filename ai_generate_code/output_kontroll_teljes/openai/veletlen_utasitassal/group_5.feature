# Csoport: 5
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html

Feature: AOO Test Cases

  Background:
    Given the application is launched

  Scenario Outline: Using existing data to create Column Chart
    Given a SW document is created
    And a table is created
    When the table is selected and menu 'Insert-)Object-)Chart' is clicked
    Then 'Chart Wizard' dialog popup is displayed
    When the data in the table is modified
    Then the chart refreshes correctly

  Scenario Outline: Formatting Chart Title Transparency
    Given a Text Document is created
    And a chart is created in the document
    When the item is chosen via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When 'This case' is input in the input field 'Y axis'
    And the 'OK' button is pressed
    Then the dialog closes correctly
    When the new title is picked up and right-clicked
    Then the context menu shows up correctly
    When 'Format Title...' is chosen
    Then the dialog 'Y Axis Title' shows up correctly
    When the tab page 'Area' is chosen
    And an item in the list box 'Fill' except 'none' is chosen
    When the tab page 'Transparency' is switched
    And the combo box 'Transparency' is chosen
    Then the spin box after it should be enabled
    When 75% is input inside the spin box
    And the 'Reset' button is pressed
    Then the combo box selection restores to 'No transparency'
    And 'Radial' is chosen in the list box 'Type'
    And '15%' is selected in the list box 'Center X'
    And '30%' is selected in the list box 'Cewnt Y'
    And '10%' is selected in the list box 'Border'
    And '50%' is selected in the list box 'Start value'
    And '0%' is selected in the list box 'End value'
    When the 'OK' button is pressed
    Then the dialog 'Y Axis Title' closes correctly
    When the item is chosen via Main Menu-)Format-)Format Selection
    Then the dialog 'Y Axis Title' shows up correctly
    When the 'Cancel' button is pressed
    Then the dialog 'Y Axis Title' closes correctly

  Scenario Outline: Dragging and moving data from row/column header
    Given an SC document is created
    When data is input into the cells
    And some formulas are created according to the data
    Then all formulas work correctly
    When a row/column with formulas is dragged and moved to another position
    Then the selected row/column is moved to the position correctly
    When Ctrl+Z is pressed
    Then 'move row/column' is undone successfully
    When Ctrl+Y is pressed
    Then 'move row/column' is redone successfully
    When several rows/columns with formulas are dragged and moved to another position
    Then the selected rows/columns are moved to the position correctly
    When Ctrl+Z is pressed
    Then 'move rows/columns' is undone successfully
    When Ctrl+Y is pressed
    Then 'move rows/columns' is redone successfully

  Scenario Outline: Chart Context Menu Mean Value Line
    Given a SC document is created, data is input, and a chart is created
    When chart title, grid, and data series are added
    Then all chart elements should be enabled
    When one data series is selected and right mouse is clicked
    Then the context menu pops up
    When 'Create Mean Value Line' is selected
    Then the mean value line is created successfully
    When the mean value line is selected and right mouse is clicked
    Then the context menu pops up
    When 'Format Mean Value Line' is selected
    Then the Mean Value Line dialog pops up
    When changes are made and 'OK' is clicked
    Then changes are applied to the mean value line successfully
    When step 4 and 5 are repeated
    When 'Data Range' is selected
    Then the data range dialog pops up
    When changes are made
    Then changes are applied to the chart successfully
