# Cluster: 31
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: List style with added paragraph style export and import

  Background:
    Given launch Apache OpenOffice and new a writer document

  Scenario Outline: Export and import list style with added paragraph style
    When input some text, enable "style list" by "F11", switch to "Numbering styles" type, and select one style list as "<list_style>"
    And click "Modify..." button in the style list box, and the "Numbering styles" dialog pop up, switch to "options" tab, click "<level>"
    And select one paragraph style as "<paragraph_style>" or other, click "ok" button to close dialog
    And switch to "paragraph styles" in style type box, and applied the paragraph style selected in step 5 to apply on the text
    And save to odt file and reopen it with AOO, and check the paragraph style
    Then same with setting in step 4

    Examples:
      | list_style       | level   | paragraph_style |
      | Numbering list 4 | level 8 | heading2        |
      | Numbering list 5 | level 10| index           |