# Csoport: 174
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html

Feature: Drag and Move Data with Conditional Formatting and Comments

  Background:
    Given Launch application and create a sc document
    Then SC document is created

  Scenario Outline: Move data with conditional formatting
    When Input data into cells
    And Click Layout-)Style List and create some styles
    Then Verify all customize styles are created
    And Select the data and click Layout-)Cell Formatting Conditions and apply different styles according to different conditions
    Then Verify conditional formatting work correctly
    When Drag and move <position> rows/columns with the format
    Then Verify the selected rows/columns are moved to the <position> correctly

    Examples:
      | position                    |
      | inside the conditional formatting range |
      | outside the conditional formatting range |

  Scenario Outline: Move data with comments
    When Input data into cells
    And Select data and click Insert-)Comments then input notes
    Then Comments are created
    When Drag and move <position> row/column with Comments to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move row/column' successfully
    When Drag and move <position> rows/columns with Comments to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or (Click 'Edit-)Undo')
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or (Click 'Edit-)Redo')
    Then Redo 'move rows/columns' successfully

    Examples:
      | position  |
      | several   |
