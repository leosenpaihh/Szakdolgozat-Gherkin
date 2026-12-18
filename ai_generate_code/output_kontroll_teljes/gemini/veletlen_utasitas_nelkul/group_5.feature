# Csoport: 5
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html

Feature: Writer Chart Operations

  Scenario: AOOTest-799 Using existing data in table to create Column Chart in SW
    Given I launch AOO and create a SW document
    And I create a table
    When I select the table and click menu Insert Object Chart
    Then the Chart Wizard dialog should popup
    And I modify the data in the table
    Then the chart should refresh correctly

  Scenario: AOOTest-651 Writer Chart Title Format DLG Transparency
    Given I create a new Text Document
    And I create a chart with any type
    When I choose Insert Titles from the main menu
    Then the Titles dialog should show up
    When I input "This case" in the Y axis input field
    And I press the OK button
    Then the dialog should close
    When I pick up the created title and right click on it
    And I choose Format Title
    Then the Y Axis Title dialog should show up
    When I choose the Area tab
    And I choose a fill item except none
    And I switch to the Transparency tab
    And I choose Transparency from the combo box
    Then the spin box should be enabled
    When I input 75% in the spin box
    And I press the Reset button
    Then the combo box selection should restore to No transparency
    When I choose Radial in the Type list box
    And I select 15% in Center X
    And I select 30% in Center Y
    And I select 10% in Border
    And I select 50% in Start value
    And I select 0% in End value
    And I press the OK button
    Then the Y Axis Title dialog should close
    When I choose Format Format Selection from the main menu
    Then the Y Axis Title dialog should show up
    When I press the Cancel button
    Then the dialog should close

  Scenario: AOOTest-269 AOO4.0 Drag and move data from row column header bar - formula not lost
    Given I launch the application and create a SC document
    And I input data into cells
    And I create some formulas
    Then all formulas should work correctly
    When I drag and move a row or column with formulas to another position
    Then the selected row or column should be moved to the position correctly
    When I press Ctrl+Z
    Then the move action should be undone
    When I press Ctrl+Y
    Then the move action should be redone
    When I drag and move several rows or columns with formulas to another position
    Then the selected rows or columns should be moved to the position correctly
    When I press Ctrl+Z
    Then the move action should be undone
    When I press Ctrl+Y
    Then the move action should be redone

  Feature: AOOTest-734 Chart ContextMenu MeanValue Line
  Scenario: Test context menu can work well when select Mean value line
    Given I create a new SC document with data and a chart
    And I add chart title, grid, and data series
    When I select one data series and right click
    Then the context menu should popup
    When I select Create Mean Value Line
    Then the Mean Value Line should be created successfully
    When I select the mean value line and right click
    Then the context menu should popup
    When I select Format Mean Value Line
    Then the Mean Value Line dialog should popup
    When I make changes and click OK
    Then changes should be applied to the mean value line successfully
    When I select the mean value line and right click
    And I select Data Range
    Then the data range dialog should popup
    When I make changes
    Then changes should be applied to the chart successfully
