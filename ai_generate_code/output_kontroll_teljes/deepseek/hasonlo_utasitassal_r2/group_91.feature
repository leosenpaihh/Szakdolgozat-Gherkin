# Csoport: 91
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: Import and export list styles with added paragraph styles in Apache OpenOffice Writer

  Background:
    Given launch Apache OpenOffice and new a writer document
    And input some text
    And enable "Styles and Formatting" dialog by "F11"
    And select "List style" from the toolbar at the top of the dialog

  Scenario Outline: Modify list style, apply it, and verify after save and reopen
    Given select "<listStyle>" style
    When click "modify..." from context menu and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box
    And click "OK" button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog double click style "<listStyle>" to apply the style
    And promote paragraphs to level <level> by clicking promote button from tool bar <promoteClicks> times
    Then the modified numbering is applied to the text successfully
    When save to odt file and reopen it with AOO
    And check the numbering
    Then the text in the document shown same effect with previous step

    Examples:
      | listStyle       | level | promoteClicks |
      | List 4          | 7     | 6             |
      | List 5          | 9     | 8             |

  Scenario: Modify Numbering list 1 style and verify after save and reopen
    Given select "Numbering list 1" style
    When click "modify..." from context menu and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box
    And click "OK" button to close the dialog
    And select some text and from 'Styles and Formatting' dialog double click style "Numbering 1" to apply the style
    Then the modified numbering is applied to the text successfully
    When save to odt file and reopen it with AOO
    And check the numbering
    Then the text in the document shown same effect with previous step

  Scenario: Create new paragraph style with list numbering and verify after save and reopen
    Given click any style and from context menu select "New" to create a new paragraph style
    And in 'Organizer' tab input "NEW_Paragraph" in name edit box
    And click 'OK' to close the dialog
    Then a new paragraph style named "NEW_Paragraph" successfully create in the paragraph style list
    When select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog
    And click "Modify" from context menu and switch to "Outline & Numbering" tab
    And select "Level 1" from "Outline level" list box
    And select "Numbering 1" from "Number Style" list box
    And click 'OK' button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog double click style 'NEW_Paragraph' to apply the style
    Then the selected paragraphs are set default numbering
    When save to odt file and reopen it with AOO
    And check the numbering
    Then the text in the document shown same effect with previous step
