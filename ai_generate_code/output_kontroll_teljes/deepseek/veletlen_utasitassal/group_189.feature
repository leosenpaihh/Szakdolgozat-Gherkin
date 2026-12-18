# Csoport: 189
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html
# Teszt: AOOTest-93_Table-Background_color.html

Feature: OOXML and Table Feature Support in AOO

  Scenario: AOOTest-1816 Check OOXML MS Word support with Underline style in AOO
    Given the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the character styles display the same between MS Word and AOO Writer

  Scenario: AOOTest-1825 Check OOXML MS Word support with Columns two and left in AOO
    Given the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the column presets display the same between MS Word and AOO Writer

  Scenario: AOOTest-1954 Check OOXML MS PowerPoint support with Checkerboard Down Direction Effect Extrance Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Checkerboard0020.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 the animation effect displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-273 Verify text cell properties alignment Asian layout mode
    Given Asian language support is enabled in Tools Options Language Settings Languages
    When a new spreadsheet is created
    And some contents are input into some cells and the cells are selected
    And the Format Cells dialog Alignment tab page is opened
    And Vertically stacked is clicked several times
    Then the state of Vertically stacked changes between Checked and Unchecked and Text degrees and Reference edge are disabled when Vertically stacked is checked
    When Vertically stacked is checked and OK is clicked
    Then texts in selected cells are vertically stacked
    When the cells are selected and the Text and Cell Properties dialog Alignment tab page is opened
    And Asian layout mode is clicked several times
    Then the state of Asian layout mode changes between Checked and Unchecked
    When Asian layout mode is checked and OK is clicked
    Then texts in selected cells display properly
    When all cells are selected and Asian layout mode is checked in Format Cells dialog
    Then the state of Asian layout mode is Don't care if there are more than one states in selected cells
    When Asian layout mode is clicked several times
    Then the state of Asian layout mode changes among Checked Unchecked and Don't care
    When Asian layout mode is set as Don't care and OK is clicked
    Then cells in selected range keep original state respectively
    When Vertically stacked is set as Unchecked and OK is clicked
    Then no cell in selected range is in Asian layout mode
    When Vertically stacked is set as Checked and OK is clicked
    Then all cells in selected range are in Asian layout mode
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved closed and re-opened
    Then Vertically stacked states are saved properly

  Scenario: AOOTest-85 TOC MarkText HeadingStyles
    Given the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC in the first page is the same as that in MS Word 2003
    When it is saved as DOC format
    Then it is saved successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated in AOO
    Then the same result as corresponding steps is obtained
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When it is saved as ODT format and closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When the above steps are repeated for other attached sample files
    Then ditto

  Scenario: AOOTest-91 Table insert and delete row and column
    Given AOO is open
    When a table with 5 rows and 4 columns is inserted
    Then the table can be inserted successfully
    When 2 rows and 4 columns are inserted
    Then 2 rows and 4 columns can be inserted successfully and row count changes to 7 and column count changes to 8
    When 3 rows and 2 columns are deleted
    Then rows and columns can be deleted successfully and row count changes to 4 and column count changes to 6
    When AOO is closed
    Then AOO can be closed successfully

  Scenario: AOOTest-93 Table background color
    Given AOO is open
    When a new writer document is created
    Then it is created successfully
    When a table is inserted and table background color is set
    Then the table background color is set successfully
    When it is saved to odt closed and reopened and the table background is checked
    Then the table backcolor is the same as in step 2
    When AOO is closed
    Then it is closed successfully
