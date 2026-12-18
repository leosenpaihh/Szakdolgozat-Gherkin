# Cluster: 84
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Drag and move data from row/column header bar

  Background:
    Given Launch application and create a sc document
    Then SC document is created

  Scenario Outline: Drag and move data with different attributes
    When Input data into cells
    And <additional_step>
    And Drag and move a row/column with <attribute> to another position
    Then Verify the selected row/column is moved to the position correctly
    And Press Ctrl+Z or (Click 'Edit-)Undo')
    Then <undo_result>
    And Press Ctrl+Y or (Click 'Edit-)Redo')
    Then <redo_result>
    And Drag and move several rows/columns with <attribute> to another position
    Then Verify the selected rows/columns are moved to the position correctly
    And Press Ctrl+Z or (Click 'Edit-)Undo')
    Then <undo_multiple_result>
    And Press Ctrl+Y or (Click 'Edit-)Redo')
    Then <redo_multiple_result>

  Examples:
    | attribute   | additional_step                             | undo_result                                       | redo_result                                       | undo_multiple_result                             | redo_multiple_result                             |
    | Comments    | Select data and click Insert-)Comments then input notes. | Undo 'move row/column' successfully              | Redo 'move row/column' successfully              | Undo 'move rows/columns' successfully           | Redo 'move rows/columns' successfully           |
    | format      | Apply format to the data:                   | Undo 'move row/column' successfully              | Redo 'move row/column' successfully              | Undo 'move rows/columns' successfully           | Redo 'move rows/columns' successfully           |
    | validity    | Click Data-)Validity and create some validity for cells: | Undo 'move row/column' successfully              | Redo 'move row/column' successfully              | Undo 'move rows/columns' successfully           | Redo 'move rows/columns' successfully           |
    | hyperlink   | Create some hyperlinks in document:         | Undo 'move row/column' successfully              | Redo 'move row/column' successfully              | Undo 'move rows/columns' successfully           | Redo 'move rows/columns' successfully           |
    | formula     | Create some formulas according to the data. | Undo 'move row/column' successfully              | Redo 'move row/column' successfully              | Undo 'move rows/columns' successfully           | Redo 'move rows/columns' successfully           |