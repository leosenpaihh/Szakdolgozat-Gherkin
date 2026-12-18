# Csoport: 106
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html

Feature: Chart and Document Functionality Tests

Scenario Outline: Y Error Bar Context Menu Operations
  Given a new spreadsheet document with data and a chart
  And chart title, grid, and data series are enabled
  When I select a data series and open the context menu
  Then the context menu should appear
  When I select "Create Y Error Bars"
  Then Y Error Bars are created successfully
  When I right-click the Y Error Bars
  Then the context menu should appear
  When I select "Format Y Error Bars"
  Then the Error Bars dialog should appear
  When I make changes and click OK
  Then changes are applied to the mean value line successfully
  When I right-click the Y Error Bars again
  And I select "Data Range"
  Then the data range dialog should appear
  When I make changes and click OK
  Then changes are applied to the chart successfully

Scenario: Auto Text Path Management
  Given a new spreadsheet document
  When I open Edit > Auto Text
  Then the Auto Text dialog appears
  When I click the Path button
  Then the Select Paths dialog appears
  When I add a path named "path1" and click OK
  Then path1 is added to the list
  When I add multiple different paths
  Then the paths are added to the list
  When I click Cancel
  Then the Select Paths dialog closes
  When I reopen the Select Paths dialog
  Then the paths are not added in the list
  When I add paths again and click OK
  Then the Select Paths dialog closes
  When I reopen the Select Paths dialog
  Then the paths are added in the list
  When I click Categories and select the Path combo box
  Then all paths are shown in the list

Scenario: Adjust Chart Type to Line Stack Series
  Given a spreadsheet document with data
  And a chart is created from the data
  And the chart is in edit mode
  When I click Layout > Chart Type
  Then the Chart Type dialog appears
  When I check "Line" in the left panel
  Then Line type is displayed in the right panel
  When I select a Line type
  Then the chart changes to the selected Line type
  When I enable "Stack series" and choose "On top" or "Percent"
  Then the chart changes to the setting correctly
  When I click OK
  And I save and close the document
  When I reopen the document
  Then the chart setting is not lost

Scenario Outline: Text Input Field in Microsoft Word Binary Filter
  Given AOO Writer is started successfully
  When I create an Input Field via Create > Field > Others
  And I select "Input field" and enter help text
  And I click Insert and OK
  Then the reference is inserted in the frame successfully
  When I save as .doc file and open in MS Office
  Then Input Fields are exported as Microsoft Word FORMTEXT fields
  When imported Microsoft Word FILLIN fields are saved as .doc
  Then they are exported as Microsoft Word FILLIN fields unless help text is filled

Scenario: Drag and Move Row or Column with Hyperlinks
  Given a spreadsheet document with hyperlinks
  When I drag a row or column with hyperlinks to another position
  Then the selected row or column is moved correctly
  When I undo the move
  Then the move is undone successfully
  When I redo the move
  Then the move is redone successfully
  When I drag multiple rows or columns with hyperlinks
  Then the selected rows or columns are moved correctly
  When I undo the move
  Then the move is undone successfully
  When I redo the move
  Then the move is redone successfully

Scenario: Copy Column to Another Table
  Given a new text document
  And a table with data and formatting
  When I select and copy a column
  And I insert another table with fewer columns
  And I select a cell and paste
  Then the data is pasted from the cell
  And the data beyond the second table column are lost
  And the second table does not add columns
  When I undo and redo
  Then the operations succeed successfully
