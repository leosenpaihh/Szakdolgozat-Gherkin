# Csoport: 19
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Cell Properties and Table of Contents Functionality

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Cell will not lock after switching from validity cell to source cells
    When <action>
    Then <expected_result>

    Examples:
      | action                                               | expected_result                                    |
      | Open the sample file                                |                                                    |
      | On sheet1, select a value for Cell F19             |                                                    |
      | Select F14 (Any cell from Cell F14 to F17)         |                                                    |
      | Try to enter the edit mode                          | Verify cells in sheet1 are editable               |
      | Repeat several times                                 | Ditto                                             |

  Scenario Outline: Text cell properties effects overline color
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                          | expected_result                                                  |
      | Input texts into a cell, then select the cell.                                                                |                                                               |
      | Enter 'Format Cells' dialog then activate Font Effects tab page.                                               | Overline color is disabled when overlining is '(Without)' or blank. |
      | Select an option from overlining list.                                                                         | Overline color is enabled, and 'Automatic' is selected by default. |
      | Select a color from overline color list, then click OK button.                                                | Preview in preview field should update, and overline color is applied properly. |
      | Repeat steps 3 and 5 several times, try different overline colors.                                             | Ditto.                                                       |
      | Select a cell range which covers the cell mentioned in step 2.                                                | Cells are selected.                                          |
      | Check overline color in Text and Cell Properties dialog.                                                       | Overline color is disabled when overlining is '(Without)' or blank. |
      | Select an option from overlining list.                                                                         | Overline color is enabled, and 'Automatic' is selected by default. |
      | Select a color from overline color list, then click OK button.                                                | Preview in preview field should update, and overline color is applied properly. |
      | Undo several times, then redo several times.                                                                   | Undo and redo should perform properly.                        |
      | Save and close file.                                                                                            |                                                               |
      | Re-open the file and check.                                                                                    | Applied overline colors should be saved properly.            |

  Scenario Outline: Insert Table of Contents with default settings
    When <action>
    Then <expected_result>

    Examples:
      | action                                                    | expected_result                                               |
      | Input two paragraphs.                                    |                                                             |
      | Assign the first paragraph to Heading 1 style and the second Heading 2 style. | Assign correctly.                                           |
      | Click 'Insert-)Index and Tables-)Indexes and Tables...' | Insert Index/Table dialog pop up.                           |
      | Click OK button                                          | A default Index and Table was inserted correctly.          |
