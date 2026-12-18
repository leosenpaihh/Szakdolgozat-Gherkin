# Csoport: 34
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1814_Text_direction.html

Feature: Jumping Table of Contents Functionality

  Background:
    Given a document with multiple pages
    And the first paragraph on page 1 is assigned to Heading 1 style
    And the second paragraph on page 1 is assigned to Heading 2 style
    And the first paragraph on page 2 is assigned to Heading 1 style
    And the second paragraph on page 2 is assigned to Heading 2 style

  Scenario: Jumping to paragraphs using Table of Contents
    When I click "Insert -> Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    When I click OK
    Then a default Index and Table should be inserted correctly
    When I move the mouse to the third TOC item
    And I press Ctrl and click on the third item
    Then it should jump to the first paragraph of page 2
    When I move the mouse to the fourth TOC item
    And I click on the fourth item
    Then nothing should happen
    When I press Ctrl and click on the fourth item
    Then it should jump to the second paragraph of page 2

Feature: Cell Comments Functionality

  Background:
    Given I have a new spreadsheet

  Scenario: Creating and pasting cell comments
    When I create a cell comment for one cell
    Then the cell comment should be created and hidden properly
    When I select the cell and copy it
    And I focus on another cell and paste
    Then the cell comment should be pasted properly
    When I repeat the previous steps several times
    Then the same results should occur
    When I undo several times and then redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I reopen the file
    Then the file should be saved properly

Feature: Comments and Pictures Support

  Scenario: Checking OOXML support for comments in pictures
    Given I have the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx
    When I open it in MS Word 2007
    Then it should display correctly
    When I open the same document in AOO
    Then it can be opened successfully
    When I check the comments for picture in both applications
    Then it should display the same between MS Word and AOO Writer

Feature: Text Direction Support

  Scenario: Checking OOXML support for text direction
    Given I have the sample document from SVN regarding text direction
    When I open it in MS Word 2007
    Then it should display correctly
    When I open the same document in AOO
    Then it can be opened successfully
    When I check the character styles in both applications
    Then it should display the same between MS Word and AOO Writer
