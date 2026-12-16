# Cluster: 31
# AI: OPENAI
# Tesztesetek száma: 2

Feature: List Style with Added Paragraph Style

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario Outline: Exporting and importing list style with added paragraph style
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    When <action6>
    Then <result6>

  Examples:
    | action1                                                                                  | result1                         |
    | input some text, enable "style list" by "F11", switch to "Numbering styles", and select one style as "Numbering list 4" | can select it                  |
    | click "Modify..." button in the style list box, and the "Numbering styles" dialog pop up, switch to "options" tab, click "level 8" | the "paragraph style" enabled  |
    | select one paragraph style as "heading2" or other, click "ok" button to close dialog  | the paragraph style is applied  |
    | switch to "paragraph styles" in style type box, and apply the paragraph style selected in step 5 to apply on the text | apply successfully              |
    | save to odt file and reopen it with AOO, and check the paragraph style                 | same with setting in step 4    |

  Scenario Outline: Importing and managing list style with added paragraph style
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    When <action6>
    Then <result6>

  Examples:
    | action1                                                                                 | result1                         |
    | input some text, enable "style list" by "F11", switch to "Numbering styles", and select one style as "Numbering list 5" | select successfully             |
    | click "Modify..." button to enable "Numbering style" dialog, switch to "options" tab, and select "level 10" | the "paragraph style" become enabled |
    | select one paragraph style as "index" or other styles, and click "ok" button to close the dialog | the paragraph style is applied on the level 10 |
    | switch to "paragraph style" in the style list box, and apply the paragraph style selected in step 4 on the text | apply successfully              |
    | save to odt file and reopen it with AOO, and check the paragraph style                  | same with setting in step 4    |