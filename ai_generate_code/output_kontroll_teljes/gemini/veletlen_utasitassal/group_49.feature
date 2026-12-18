# Csoport: 49
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html

Feature: Document Editing and Compatibility Features

  Scenario Outline: Drag and move data with validity from row/column header bar
    Given the user has created an SC document
    And the user has input data into cells
    And the user has created validity for cells
    When the user drags and moves <count> rows/columns with validity cells to another position
    Then the selected <count> rows/columns are moved to the position correctly
    And the user performs an undo operation
    Then the move operation is undone successfully
    And the user performs a redo operation
    Then the move operation is redone successfully

    Examples:
      | count   |
      | a       |
      | several |

  Scenario: Verify Footnotes and Endnotes Custom Mark in AOO
    Given a sample document with CustomMark Footnotes and Endnotes exists
    When the user opens the document in MS Word 2007
    And the user opens the same document in AOO Writer
    Then the document opens successfully in AOO
    And the cross reference display in AOO matches the display in MS Word 2007
