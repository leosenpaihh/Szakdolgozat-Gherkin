# Cluster: 104
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Paragraph Style Import and Export in AOO

  Background:
    Given I launch Apache OpenOffice and create a new writer document

  Scenario Outline: Add paragraph style and verify import/export
    When I input some text and enable the "styles list" dialog by pressing "F11"
    And I select "Numbering style" in the style type list box
    Then many styles will be shown in the style box
    When I select "<Bullet Style>" style
    And I click "Modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph styles" become enabled
    When I select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1" is set successfully
    When I switch to paragraph style in the style type box and apply "heading 1" to the text
    Then it is applied successfully
    When I save the document to an odt file and reopen it with AOO
    Then the text in the document shows the same effect as in the previous step 

  Examples:
    | Bullet Style   |
    | Bullet 1      |
    | Bullet 2      |
    | Bullet 3      |
    | Numbering list 2 |
    | Bullet 3      |