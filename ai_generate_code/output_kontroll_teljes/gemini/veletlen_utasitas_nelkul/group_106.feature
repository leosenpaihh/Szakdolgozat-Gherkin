# Csoport: 106
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html

Feature: Chart Context Menu Y Error Bar
  Scenario: Test context menu can work well when select Y Error Bar
    Given a new spreadsheet document with data and a created chart
    And all chart elements are enabled including title and grid
    When I select a data series and right click
    And I select Create Y Error Bars
    Then Y Error Bars are created successfully
    When I select the Y Error Bars and right click
    And I select Format Y Error Bars
    Then the Error Bars dialog pops up
    When I make changes and click ok
    Then changes are applied to the mean value line successfully
    When I select Data Range
    Then the data range dialog pops up
    And changes are applied to the chart successfully

Feature: AutoText Add several paths
  Scenario: Verify the basic function of Auto Text
    Given I have a new word processor document
    When I select menu Edit then Auto Text
    And I click the Path button
    And I add a path named path1
    And I add several different paths to the list
    And I click Cancel
    And I reopen the Select Paths dialog
    Then the added paths are not in the list
    When I perform the add path steps again and click OK
    And I reopen the Select Paths dialog
    Then the added paths are in the list
    When I click Categories button and click the Path combo box
    Then all paths are displayed in the list

Feature: Adjust chart Chart type Line Stack series
  Background:
    Given I launch the application and create a spreadsheet document
    And I input data items and counts
    And I select a range and create a chart
    And I double-click the chart to enter edit mode

  Scenario: Adjust chart to Line Stack series
    When I click Layout then Chart Type
    Then the Chart Type dialog pops up
    When I check Line in the left panel
    Then the Line type is displayed in the right panel
    When I select a type in the list
    Then the chart changes to the selected Line type
    When I check the option Stack series and choose On top or Percent
    Then the chart changes to the setting correctly
    When I click OK
    And I save and close the document then re-open
    Then the chart setting is preserved

Feature: Text Input Field Microsoft Word binary filter
  Background:
    Given I start AOO Writer

  Scenario: Verify Input Field behavior with Microsoft Word binary filter
    When I create a new field by selecting Create then Field then Others
    And I switch to the Functions tab
    And I select Input field in the Type list
    And I type the help tip text and click Insert and OK
    Then the reference is inserted in the frame successfully
    When I save as .doc file and open in MS Office
    Then the Input Field is exported as a Microsoft Word FORMTEXT field
    When I import Microsoft Word FILLIN fields and save as .doc
    Then these are exported as Microsoft Word FILLIN fields unless help text is provided

Feature: Drag and move data from row column header bar
  Scenario: Drag and move data with hyperlinks
    Given I launch the application and create a spreadsheet document
    And I create some hyperlinks in the document
    When I drag a row or column with a hyperlink to another position
    Then the selected row or column is moved to the new position correctly
    When I perform an Undo operation
    Then the move is undone successfully
    When I perform a Redo operation
    Then the move is redone successfully
    When I drag multiple rows or columns with hyperlinks to another position
    Then the selected rows or columns are moved to the new position correctly
    When I perform an Undo operation
    Then the multiple move is undone successfully
    When I perform a Redo operation
    Then the multiple move is redone successfully

Feature: Copy column to another table
  Scenario: Copy column from one table to another with fewer columns
    Given I have a new text document
    And I create a table with data and formatting
    When I select and copy a column
    And I insert another table with fewer columns than the first
    And I select a cell and paste
    Then the data is pasted starting from the selected cell
    And data beyond the second table column are truncated
    And the second table does not add columns
    When I perform Undo or Redo
    Then the action completes successfully
