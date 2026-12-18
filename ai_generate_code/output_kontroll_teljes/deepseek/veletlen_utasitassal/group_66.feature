# Csoport: 66
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Graphic bullets import and editing

  Scenario: Verify graphic bullets imported from MS Word 2003 document
    Given launch AOO and open the sample file
    Then the sample file should open successfully
    When go to page 8 and check the complex graphic bullet
    Then it should be the same as in MS 2003 Office
    When select some graphic bullets and modify them to another graphic bullet format
    Then the bullets should be modified correctly
    When select one graphic bullet and delete it
    Then it should be deleted successfully
    When insert some text between two lines of text with different graphic bullets
    Then the bullet should be added automatically beyond this text
    When select some complex bullets and increase indent many times, then decrease indent many times
    Then indent should be increased and decreased correctly
    When undo all previous steps, then redo all previous steps
    Then redo and undo should work correctly
    When save the sample file in *.doc type and reopen it with AOO
    Then it should open and all graphic bullets should be shown correctly
    When save the sample file in *.odt type and reopen it with AOO
    Then it should open and all graphic bullets should be shown correctly


Feature: Table of contents creation from outline

  Scenario Outline: Create TOC from outline with heading styles
    Given a new Text Document is created
    And 3 paragraphs are input with Heading 1, Heading 2, and Heading 3 styles applied respectively
    When select menu Insert -> Indexes and Tables -> Indexes and Tables in the Index/Table tab
    Then the Indexes and Tables dialog should pop up
    When check off Outline and click OK
    Then a TOC should be inserted and the 3 paragraphs should not be in the TOC
    When reopen the Indexes and Tables dialog by editing the TOC, check on Outline, and click OK
    Then a TOC should be inserted and the 3 paragraphs should be in the TOC

    Examples:
      | Scenario | Importance |
      | Manual | High |
