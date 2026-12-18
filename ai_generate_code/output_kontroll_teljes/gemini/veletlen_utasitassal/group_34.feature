# Csoport: 34
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1814_Text_direction.html

Feature: Document and Spreadsheet functionality testing

  Scenario: Default jumping TOC with Ctrl+Click in multi-page document
    Given a new text document with two pages
    And two paragraphs in page 1 assigned to Heading 1 and Heading 2 styles
    And two paragraphs in page 2 assigned to Heading 1 and Heading 2 styles
    When I insert a default Index and Table
    And I press Ctrl and click the third TOC item
    Then the cursor jumps to the first paragraph of page 2
    When I click the fourth TOC item without Ctrl
    Then no jump occurs
    When I press Ctrl and click the fourth TOC item
    Then the cursor jumps to the second paragraph of page 2

  Scenario Outline: Cell comments copy and paste
    Given a new spreadsheet
    When I create a comment for a cell
    And I copy the cell
    And I paste the cell to another location
    Then the cell comment should be pasted properly
    When I perform <action>
    Then undo and redo should perform properly
    And the file should be saved and re-opened properly

    Examples:
      | action |
      | repeat copy and paste several times |
      | undo several times then redo several times |

  Scenario: Verify OOXML comment support for pictures
    Given a sample document containing comments for pictures
    When I open the document in AOO Writer
    Then the display of comments for pictures should match the original MS Word document

  Scenario: Verify OOXML text direction support
    Given a sample document containing text direction styles
    When I open the document in AOO Writer
    Then the character styles should display the same as in the original MS Word document
