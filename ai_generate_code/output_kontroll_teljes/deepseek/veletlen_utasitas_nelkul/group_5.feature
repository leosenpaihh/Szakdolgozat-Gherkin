# Csoport: 5
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html

Feature: Chart and Spreadsheet Functionality

  Scenario: Using existing data in table to create Column Chart in SW
    Given Launch AOO and create a SW document
    When Create table
    And Select the table, click menu 'Insert->Object->Chart'
    Then 'Chart Wizard' dialog popup
    When Modify the data in table
    Then Chart refresh correctly

  Scenario: Writer Chart Title Format DLG Transparency
    Given New a Text Document
    And Create a chart with any type in the new created document
    When Choose item via Main Menu->Insert->Titles
    Then The dialog 'Titles' show up correctly
    When Input 'This case' in the input field 'Y axis'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Choose item 'Format Title...'
    Then The dialog 'Y Axis Title' show up correctly
    When Choose tab page 'Area'
    And Choose any item in the list box 'Fill' except 'none'
    And Switch to tab page 'Transparency'
    And Choose combo box 'Transparency'
    Then The spin box after it should be enabled
    When Input 75% inside the spin box
    And Press push button 'Reset'
    Then The Combo box selection restore to 'No transparency'
    When Choose 'Radial' in list box 'Type'
    And Select '15%' in the list box 'Center X'
    And Select '30%' in the list box 'Center Y'
    And Select '10%' in the list box 'Border'
    And Select '50%' in the list box 'Start value'
    And Select '0%' in the list box 'End value'
    And Press push button 'OK'
    Then The dialog 'Y Axis Title' closed correctly
    When Choose item via Main Menu->Format->Format Selection
    Then The Dialog 'Y Axis Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Y Axis Title' closed correctly

  Scenario: AOO4.0 Drag and move data from row/column header bar - formula not lost
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Create some formulas according to the data
    Then Verify all formulas work correctly
    When Drag and move a row/column with the formulas to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with the formulas to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move rows/columns' successfully

  Scenario: Chart ContextMenu MeanValue Line
    Given Test context menu can work well when select Mean value line
    When New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    And Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create Mean Value Line
    Then Mean Value Line created successfully
    When Select the mean value line and right click mouse
    Then Pop up context menu
    When Select Format Mean Value Line
    Then Pop up Mean value Line dialog
    When Make some changes and click ok
    Then Changes applied to mean value line successfully
    When Repeat step 4 and 5
    And Select Data Range
    Then Pop up data range dialog
    When Make some changes
    Then Changes applied to chart successfully
