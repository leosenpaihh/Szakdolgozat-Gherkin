# Csoport: 174
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html

Feature: Spreadsheet row and column manipulation

  Scenario: Drag and move data from row and column header bar with conditional formatting
    Given the application is launched and a sc document is created
    And data is input into cells
    And styles are created via Layout - Style List
    And data is selected and conditional formatting is applied via Layout - Cell Formatting Conditions with different styles according to different conditions
    When several rows or columns with the format are dragged and moved to a position inside the range which is applied the conditional formatting
    Then the selected rows or columns are moved to the position correctly
    When several rows or columns with the format are dragged and moved to a position outside the range which is applied the conditional formatting
    Then the selected rows or columns are moved to the position correctly

  Scenario: Drag and move data from row and column header bar with comments
    Given the application is launched and a sc document is created
    And data is input into cells
    And data is selected and comments are inserted via Insert - Comments with notes
    When a row or column with comments is dragged and moved to another position
    Then the selected row or column is moved to the position correctly
    When undo is performed via Ctrl+Z or Edit - Undo
    Then the move row or column is undone successfully
    When redo is performed via Ctrl+Y or Edit - Redo
    Then the move row or column is redone successfully
    When several rows or columns with comments are dragged and moved to another position
    Then the selected rows or columns are moved to the position correctly
    When undo is performed via Ctrl+Z or Edit - Undo
    Then the move rows or columns is undone successfully
    When redo is performed via Ctrl+Y or Edit - Redo
    Then the move rows or columns is redone successfully

  Scenario: Animation entrance fly in from left effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0020.pptx is opened in MS PowerPoint 2007 and the animation effect is observed
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played via main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Comments hyperlink
    Given the following sample documents from svn (MS_Word_2007/comments/) are opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the comments for hyperlink display the same between MS Word and AOO Writer

  Scenario: TOC settings built-in format fancy
    Given the sample file is available
    When the TOC in the first page is checked and compared with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    And the jump function works well, Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Number format
    Given a new Text Document is created
    And a table is created and numbers are input in cells
    When Table - Number Format is clicked
    Then the Number Format dialog pops up
    When the Category is changed to Number
    And the Decimal places is changed to 5 and Leading zeroes to 4 in the Options section
    And Negative numbers red and Thousands separator are checked
    And OK is clicked
    Then the Number Format dialog closes and the number in the cell changes the format as set in the dialog
    When the cell number is copied and pasted to another table cell
    Then the paste succeeds and the format is kept
    When undo and redo are performed
    Then undo and redo succeed successfully

  Scenario: Character border and underline style
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn (MS_Word_2007/character/character_border/) is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles display the same between MS Word and AOO Writer
