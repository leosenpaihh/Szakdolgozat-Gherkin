# Csoport: 189
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html
# Teszt: AOOTest-93_Table-Background_color.html

Feature: OOXML and Table Features Support in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Verify OOXML support with various features in AOO
    When the user opens the sample document "<sample_document>" in MS Word 2007
    Then the document should be opened successfully
    When the user opens it in AOO
    Then it should also be opened successfully
    And the display of "<feature>" should be the same between MS Word and AOO Writer

    Examples: 
      | sample_document                                               | feature                                                                |
      | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx     | Underline style                                                         |
      | FFCMS2007FFCSW_Columns_paragraph0000.docx                  | Columns (two and left)                                                 |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx             | Checkerboard Down Direction Effect Extrance Animation Effect           |

  Scenario: Verify Asian layout mode functionality
    Given the user opens a new spreadsheet
    Then a new spreadsheet should be created
    When the user checks on 'Show UI elements for East Asian writings' in Tools -> Options -> Language Settings -> Languages
    And the user inputs some contents into some cells and selects the cells
    And the user enters the 'Format Cells' dialog and activates the Alignment tab page
    And the user clicks on Vertically stacked several times
    Then the state of Vertically stacked should change between 'Checked' and 'Unchecked'
    And Text degrees and Reference edge should be disabled when Vertically stacked is checked
    When the user checks on Vertically stacked and clicks OK button
    Then texts in selected cells should be vertically stacked
    When the user selects the same cells and enters Text and Cell Properties dialog
    And the user activates the Alignment tab page
    And the user clicks on Asian layout mode several times
    Then the state of Asian layout mode should change between 'Checked' and 'Unchecked'
    When the user checks on Asian layout mode and clicks OK button
    Then texts in selected cells should display properly
    When the user selects all cells and checks Asian layout mode in 'Format Cells' dialog
    Then the state is 'Don't care' if there are more than one states in selected cells
    When the user clicks on Asian layout mode several times
    Then the state should change among 'Checked', 'Unchecked' and 'Don't care'
    When the user sets Asian layout mode as 'Don't care' and clicks OK button
    Then cells in selected range should keep original states respectively
    When the user repeats the steps and sets Vertically stacked as 'Unchecked' and clicks OK button
    Then no cell in the selected range should be in Asian layout mode
    When the user repeats the steps and sets Vertically stacked as 'Checked' and clicks OK button
    Then all cells in selected range should be in Asian layout mode
    When the user undoes and redoes several times
    Then undo and redo should perform properly
    When the user saves and closes the file
    Then the vertically stacked states should be saved properly

  Scenario: Verify TOC marking in AOO
    Given the user starts AOO and opens the sample file
    Then the sample file should be opened successfully
    When the user checks the TOC on the first page and compares it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When the user saves it as DOC format
    Then it should save successfully
    When the user closes the new saved DOC file and repeats the previous steps
    Then the result should be the same as corresponding steps
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC should display well, the same as the original DOC file
    When the user opens the original sample file in AOO Writer
    Then the sample file should be opened successfully
    When the user saves it as ODT format, then closes and reopens the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003
    When the user repeats the above steps for the other attached sample files
    Then the result should be the same as the corresponding steps

  Scenario: Verify table row and column insertion and deletion
    Given the user opens AOO
    When the user inserts a table with 5 rows and 4 columns
    Then the table should be inserted successfully
    When the user inserts 2 rows and 4 columns
    Then 2 rows and 4 columns should be inserted successfully, changing the row count to 7 and column count to 8
    When the user deletes 3 rows and 2 columns
    Then the rows and columns should be deleted successfully, changing the row count to 4 and column count to 6
    When the user closes AOO
    Then AOO should close successfully

  Scenario: Verify table background color settings
    Given the user opens AOO
    When the user creates a new writer document
    Then it should be created successfully
    When the user inserts a table and sets the table background color
    Then the table background color should be set successfully
    When the user saves it to ODT, closes and reopens the file, and checks the table background
    Then the table background color should be the same as in the previous step
    When the user closes AOO
    Then it should close successfully
