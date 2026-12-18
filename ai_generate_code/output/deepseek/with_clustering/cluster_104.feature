# Cluster: 104
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: List style of added paragraph style can be imported and exported successfully

  Scenario Outline: Add paragraph style to a list style and verify export/import
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text and enable the styles list dialog by pressing F11
    And I select Numbering style in the style type list box
    When I select the "<listStyle>" style
    And I click the Modify button in the style box so the Numbering style dialog pops up
    Then the paragraph styles section becomes enabled
    When I select the paragraph style "Heading 1" and click OK to close the dialog
    Then the "Heading 1" style is set successfully
    When I switch to paragraph style in the style type box and apply "Heading 1" to the text
    Then the style is applied successfully
    When I save to an odt file and reopen it with Apache OpenOffice
    Then the paragraph style shows the same effect as when it was applied

    Examples:
      | listStyle        |
      | Bullet 1         |
      | Bullet 2         |
      | Bullet 3         |
      | Numbering list 2 |