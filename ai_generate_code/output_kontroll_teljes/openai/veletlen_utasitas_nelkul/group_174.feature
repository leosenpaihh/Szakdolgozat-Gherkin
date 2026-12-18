# Csoport: 174
# Feltetel: veletlen_utasitas_nelkul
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
    Given the application is launched and a sc document is created

  Scenario: Drag and move data to a position inside the range with conditional formatting
    When input data into cells
    And click Layout-)Style List and create some styles
    And select the data and click Layout-)Cell Formatting Conditions and apply different styles according to different conditions
    And drag and move several rows/columns with the format to the position inside the range which is applied the conditional formatting
    Then verify conditional formatting works correctly

  Scenario: Drag and move data to a position outside the range with conditional formatting
    When input data into cells
    And click Layout-)Style List and create some styles
    And select the data and click Layout-)Cell Formatting Conditions and apply different styles according to different conditions
    And drag and move several rows/columns with the format to the position outside the range which is applied the conditional formatting
    Then verify conditional formatting works correctly

  Scenario: Check OOXML support with Fly In From Left Effect
    Given the sample document is opened in MS PowerPoint 2007
    When play it by main menu or press F5
    Then see animation effect

  Scenario: Verify Comments hyperlink support in AOO
    Given the sample documents are opened in MS Word 2007
    When check the comments for hyperlink
    Then it displays the same between MS Word and AOO Writer

  Scenario: Verify Built-in TOC styles in AOO
    Given the TOC is checked on the first page and compared with MS Word 2003
    Then the TOC in AOO is the same with that in MS Word 2003

  Scenario: Number Format settings
    When a new Text Document is created
    And a table is created and numbers are input into cells
    And click 'Table-)Number Format...'
    And change Category to 'Number'
    And change the 'Decimal places' to 5 and 'Leading zeroes' to 4
    And check on 'Negative numbers red' and 'Thousands separator'
    And click OK button
    Then the number in the cell should change the format as set in the dialog

  Scenario: Check OOXML support with Underline style in AOO
    Given the sample document is opened in MS Word 2007
    When check the character styles
    Then it displays the same between MS Word and AOO Writer

  Scenario: Drag and move data with Comments
    Given data is input into cells
    And data is selected and comments are created
    When drag and move a row/column with Comments to another position
    Then verify the selected row/column is moved to the position correctly
    When press Ctrl+Z
    Then undo 'move row/column' successfully
    When press Ctrl+Y
    Then redo 'move row/column' successfully
    When drag and move several rows/columns with Comments to another position
    Then verify the selected rows/columns are moved to the position correctly
    When press Ctrl+Z
    Then undo 'move rows/columns' successfully
    When press Ctrl+Y
    Then redo 'move rows/columns' successfully
