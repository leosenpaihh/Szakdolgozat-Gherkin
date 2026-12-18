# Cluster: 91
# AI: OPENAI
# Tesztesetek száma: 4

Feature: List Style Paragraph Management in Apache OpenOffice

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document successfully

  Scenario Outline: Importing and exporting list styles with paragraph styles
    When the user inputs some text and enables the "Styles and Formatting" dialog by pressing "F11"
    And the user selects "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When the user selects "<List Style>" style
    And the user clicks "modify..." from the context menu, and the "Numbering style" dialog pops up
    And the user selects a different numbering style from the default one from 'Numbering' list box and clicks "OK" button to close the dialog
    And the user selects some paragraphs and double clicks style "<List Style>" to apply the style
    Then the selected paragraphs are set to the default numbering
    When the user promotes paragraphs selected to level "<Level>" by clicking the promote button from the toolbar "<Promote Count>" times
    Then the modified numbering is applied to the text successfully
    When the user saves to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as previous step

  Examples:
    | List Style  | Level | Promote Count |
    | Numbering 1 | 0     | 0             |
    | List 4     | 7     | 6             |
    | List 5     | 9     | 8             |
    | NEW_Paragraph| 1    | 0             |

  Scenario: Defining and modifying a new paragraph style
    Given the user has launched Apache OpenOffice and created a new writer document successfully
    When the user inputs some text and enables the "Styles and Formatting" dialog by pressing "F11"
    And the user clicks any style and selects "New" to create a new paragraph style
    And the user inputs "NEW_Paragraph" in the name edit box and clicks 'OK' to close the dialog
    Then a new paragraph style named "NEW_Paragraph" is successfully created in the paragraph style list
    When the user selects "NEW_Paragraph" style in the paragraph style list and clicks "Modify"
    And the user switches to the "Outline & Numbering" tab
    And the user selects "Level 1" from the "Outline level" list box
    And the user selects "Numbering 1" from the "Number Style" list box and clicks 'OK' button to close the dialog
    When the user selects some paragraphs and double clicks style 'NEW_Paragraph' to apply the style
    Then the selected paragraphs are set to default numbering
    When the user saves to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as previous step