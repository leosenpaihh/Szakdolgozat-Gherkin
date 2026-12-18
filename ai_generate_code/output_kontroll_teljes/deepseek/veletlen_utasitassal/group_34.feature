# Csoport: 34
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1814_Text_direction.html

Feature: Spreadsheet and Writer functionality tests

  Scenario: Default jumping TOC with Ctrl+Click in multi-pages
    Given a new text document with two pages
    And two paragraphs in page 1 and two paragraphs in page 2
    And the first paragraph assigned to Heading 1 style and the second to Heading 2 style for both pages
    When I click Insert - Indexes and Table - Indexes and Tables
    And I click OK in the Index/Table dialog
    Then a default Index and Table is inserted correctly
    When I move the mouse on the third TOC item
    And I press Ctrl and click any part of the third item
    Then it jumps to the first paragraph of page 2
    When I move the mouse on the fourth TOC item
    And I click any part of the item
    Then no jumping happens
    When I press Ctrl and click any part of the fourth item
    Then it jumps to the second paragraph of page 2

  Scenario: Copy and paste cell comments in spreadsheet
    Given a new spreadsheet
    When I create a cell comment for one cell
    Then the cell comment is created and hidden properly
    When I select the cell and copy it
    And I focus on another cell and paste
    Then the cell comment is pasted properly
    When I repeat the copy and paste steps several times
    Then the cell comments are pasted correctly each time
    When I undo several times and redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I reopen the file
    Then the file is saved properly

  Scenario: OOXML MS Word comments for picture support
    Given the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx opened in MS Word 2007
    When I open the document in AOO
    Then it opens successfully
    And the comments for picture display the same as in MS Word

  Scenario: OOXML MS Word text direction support
    Given the sample documents from the text_direction directory opened in MS Word 2007
    When I open the documents in AOO
    Then they open successfully
    And the character styles display the same as in MS Word
