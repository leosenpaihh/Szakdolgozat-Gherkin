# Csoport: 106
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-793_AutoText_-_Add_several_paths_at_the_same_time.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
# Teszt: AOOTest-259_Drag_and_move_data_from_row_column_header_bar_-_hyperlink_not_lost.html
# Teszt: AOOTest-691_Copy_column_to_another_table.html

Feature: Spreadsheet and Document Management

  Scenario: Verify Y Error Bar functionality in charts
    Given a new spreadsheet document with data
    And a chart created with all elements enabled
    When I select a data series and click the right mouse button
    And I select Create Y Error Bars
    Then Y Error Bars are created successfully
    When I right click the Y Error Bars and select Format Y Error Bars
    Then the Error Bars dialog pops up
    When I make changes and click OK
    Then changes are applied to the mean value line
    When I open the Data Range dialog and make changes
    Then changes are applied to the chart successfully

  Scenario: Add and manage Auto Text paths
    Given a new text document
    When I navigate to Edit Auto Text
    And I click the Path button
    And I add multiple paths named "path1" through "pathN"
    And I click Cancel
    Then the added paths are not persisted in the list
    When I repeat the process and click OK
    And I reopen the Select Paths dialog
    Then the paths are persisted in the list

  Scenario Outline: Adjust chart type and stack series
    Given a spreadsheet document with data
    And a chart created from the selected range
    When I set chart type to "<Type>"
    And I set Stack series to "<Option>"
    And I click OK
    Then the chart changes to the setting correctly
    And the setting is preserved after saving and reopening
    Examples:
      | Type | Option |
      | Line | On top |
      | Line | Percent |

  Scenario: Input field compatibility with Microsoft Word binary filter
    Given AOO Writer is started
    When I create an Input field via Insert Field Others and click OK
    Then the reference is inserted successfully
    And saving as .doc preserves the field as a FORMTEXT field in MS Office
    When I import Microsoft Word FILLIN fields and save as .doc
    Then fields are exported as FILLIN fields unless tooltip text is provided

  Scenario Outline: Drag and move data with hyperlinks
    Given a spreadsheet document with hyperlinks
    When I drag and move the selected <Target> to a new position
    Then the data is moved to the new position correctly
    When I perform an Undo operation
    Then the move is reverted successfully
    When I perform a Redo operation
    Then the move is reapplied successfully
    Examples:
      | Target |
      | row |
      | column |
      | rows |
      | columns |

  Scenario: Copy columns between tables
    Given a text document with two tables
    When I copy columns from the first table
    And I paste them into a cell in the second table
    Then data beyond the second table column limit are lost
    And the second table does not add extra columns
    When I perform Undo and Redo
    Then the operations are completed successfully
