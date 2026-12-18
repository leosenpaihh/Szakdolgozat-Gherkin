# Csoport: 91
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style Paragraph Style Import and Export in AOO

  Background:
    Given launch Apache OpenOffice and new a writer document

  Scenario Outline: Import and export list style with added paragraph style
    When input some text and enable "Styles and Formatting" dialog by "F11"
    And select the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    And select "<ListStyle>" style
    And click "modify..." from context menu and the "Numbering style" dialog pops up
    And select a different numbering style from default one from 'Numbering' list box and click "OK" button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog, double click style '<ListStyle>' to apply the style
    And promote paragraphs selected to level <Level> by clicking promote button from toolbar <PromoteCount> times
    And save to odt file and reopen it with AOO
    Then check the numbering should show the same effect with previous step

  Examples:
    | ListStyle   | Level | PromoteCount |
    | Numbering 1 | 1     | 0            |
    | List 4     | 7     | 6            |
    | List 5     | 9     | 8            |
    | NEW_Paragraph | 1   | 0            |
