# Csoport: 189
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html
# Teszt: AOOTest-93_Table-Background_color.html

Feature: OOXML Underline Style Support
  Scenario: Check underline style display in AOO Writer
    Given a sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx is opened in MS Word 2007
    When the document is opened in AOO Writer
    Then the document opens successfully
    And the character styles display the same in AOO Writer as in MS Word

Feature: OOXML Columns Two and Left Support
  Scenario: Check columns two and left display in AOO Writer
    Given a sample document FFCMS2007FFCSW_Columns_paragraph0000.docx is opened in MS Word 2007
    When the document is opened in AOO Writer
    Then the document opens successfully
    And the column presets display the same in AOO Writer as in MS Word

Feature: OOXML Checkerboard Down Direction Entrance Animation Effect
  Scenario: Check checkerboard down animation effect in AOO Impress
    Given a sample document FFCMS2007FFCSD_Animation_Checkerboard0020.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO Impress
    Then the document opens successfully
    And the animation effect displays the same in AOO Impress as in MS PowerPoint when played

Feature: Text and Cell Properties Alignment Asian Layout Mode
  Scenario: Apply and modify Asian layout mode in text and cell properties
    Given a new spreadsheet is created
    And Show UI elements for East Asian writings is checked in Tools Options Language Settings Languages
    And some contents are input into some cells and the cells are selected
    When Format Cells dialog is entered and Alignment tab page is activated
    And Vertically stacked is clicked several times
    Then the state of Vertically stacked changes between Checked and Unchecked
    And Text degrees and Reference edge are disabled when Vertically stacked is checked
    When Vertically stacked is checked and OK button is clicked
    Then texts in selected cells are vertically stacked
    When some cells from step 3 are selected and Text and Cell Properties dialog is entered and Alignment tab page is activated
    And Asian layout mode is clicked several times
    Then the state of Asian layout mode changes between Checked and Unchecked
    When Asian layout mode is checked and OK button is clicked
    Then texts in selected cells display properly
    When all cells from step 2 are selected
    And Asian layout mode is checked in Format Cells dialog
    Then the state of Asian layout mode is Don't care if there are more than one states in selected cells
    When Asian layout mode is clicked several times
    Then the state of Asian layout mode changes among Checked, Unchecked and Don't care
    When Asian layout mode is set as Don't care and OK button is clicked
    Then cells in selected range keep original state respectively
    When steps 6 and 7 are repeated then Vertically stacked is set as Unchecked and OK button is clicked
    Then none cell in selected range is in Asian layout mode
    When steps 6 and 7 are repeated then Vertically stacked is set as Checked and OK button is clicked
    Then all cells in selected range are in Asian layout mode
    When undo several times and redo several times
    Then undo and redo perform properly
    When file is saved and closed
    And file is re-opened and checked
    Then Vertically stacked states are saved properly

Feature: TOC Mark Text Heading Styles
  Scenario: Check TOC heading styles display in AOO Writer
    Given AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC in first page is checked and compared with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When the file is saved as DOC format
    Then save as successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then same result as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then TOC displays well same as original doc file in MS Word 2003
    When original sample file is opened in AOO Writer
    Then sample file is opened successfully
    When the file is saved as ODT format and closed and reopened in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When above steps are repeated for other attached sample files
    Then same result as before

Feature: Table Insert Delete Row Column
  Scenario: Insert and delete table rows and columns
    Given AOO is opened
    When a table with 5 rows and 4 columns is inserted
    Then the table is inserted successfully
    When 2 rows and 4 columns are inserted
    Then 2 rows and 4 columns are inserted successfully and row count changes to 7 and column count changes to 8
    When 3 rows and 2 columns are deleted
    Then rows and columns are deleted successfully and row count changes to 4 and column count changes to 6
    When AOO is closed
    Then AOO is closed successfully

Feature: Table Background Color
  Scenario: Set table background color and verify after save and reopen
    Given AOO is opened
    When a new writer document is created
    Then new document is created successfully
    When a table is inserted and table background color is set
    Then table background color is set successfully
    When the file is saved to odt and closed and reopened and table background is checked
    Then the table backcolor is same as in step 2
    When AOO is closed
    Then AOO is closed successfully
