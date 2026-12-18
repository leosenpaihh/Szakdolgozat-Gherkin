# Csoport: 106
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html

Feature: Chart Context Menu Y Error Bar
  Scenario: Test context menu can work well when select Y Error Bar
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create Y Error Bars
    Then Y Error Bars created successfully
    When Select the Y Error Bars and right click mouse
    Then Pop up context menu
    When Select Format Y Error Bars
    Then Pop up Error Bars dialog
    When Make some changes and click ok
    Then Changes applied to mean value line successfully.
    When Repeat step 4 and 5
    When Select Data Range
    Then Pop up data range dialog
    When Make some changes
    Then Changes applied to chart successfully

Feature: Auto Text - Add several paths at the same time
  Scenario: verify the basic function of Auto Text
    Given New a SW
    When Select menu Edit->Auto Text
    Then The Auto Text dialog pops up
    When Click Path button
    Then The Select Paths dialog pops up
    When Click Add button,select a path,named path1,OK
    Then The path1 is added to the list
    When Do step 4 several times,select different paths to add
    Then The pathN are added to the list
    When Click Cancel
    Then The Select Paths dialog is closed
    When Reopen Select Paths dialog
    Then The pathN are not added in the list
    When Do step 5 again,Click OK button
    Then The Select Paths dialog is closed
    When Reopen Select Paths dialog
    Then The pathN are added in the list
    When Click Categories button on Auto Text dialog,click the combo box Path
    Then All paths are in the list

Feature: Adjust chart Chart type Line Stack series
  Scenario: Adjust chart Chart type Line Stack series
    Given Launch Application and create a sc document and input data,such as this Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    And Select a range from the data then click Insert->Chart.
    And Click Finish button and a chart is created on the selected range.
    And Double-click the chart to chart edit mode.
    When Click Layout->Chart Type.
    Then Chart Type dialog pops up.
    When Check 'Line' in left panel.
    Then Line type is displayed in right panel.
    When Select one type in type list:
    Then The chart changes to the selected Line type.
    When Check the option 'Stack series' then choose 'On top' or 'Percent'.
    Then The chart changes to the setting correctly.
    When Click OK.
    When Save and close document then re-open.
    Then The chart setting is not lost.

Feature: Text Input Field-Microsoft Word binary filter
  Background:
    Given Open AOO
  Scenario: To enable the user to enter respectively leave an Input Field special hidden characters are inserted for the cursor traveling
    When Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others...",Switch to Functions Tab,Select "Input field" in the Type list area,type the text that you want to display as a help tip when you rest the mouse pointer over the field.Click Insert button.Click OK button.
    Then The reference was inserted in Frame successfully
    When Save as .doc file ,open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields.
    When When imported Microsoft Word FILLIN fields, save as .doc file , open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled.

Feature: Drag and move data from row column header bar - hyperlink not lost
  Scenario: Drag and move data from row column header bar - hyperlink not lost
    Given Launch application and create a sc document.
    Then SC document is created.
    When Create some hyperlinks in document:
    When Drag a row or column with hyperlink to other position and release mouse.
    Then Verify the selected row/column is moved to the new position correctly.
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move row/column' successfully.
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move row/column' successfully.
    When Drag some rows or columns with hyperlinks to other position and release mouse.
    Then Verify the selected rows/columns are moved to the new position correctly.
    When Press Ctrl+Z or (Click 'Edit->Undo')
    Then Undo 'move rows/columns' successfully.
    When Press Ctrl+Y or (Click 'Edit->Redo')
    Then Redo 'move rows/columns' successfully.

Feature: Copy column to another table
  Scenario: Copy column to another table
    Given New a Text Docuemnt
    And Create a table, input some data in cells, and format the table
    And Select column(s),copy
    When Insert another table,make sure the column is less than the first, select a cell ,paste
    Then The data is pasted from the cell, the data beyond the second table column are lost, and the second table does not add column for them.
    When Undo/Redo
    Then Successfully
