# Csoport: 91
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style Paragraph Style Import and Export

  Background: 
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario Outline: Import and Export List Style with Added Paragraph Style
    When the user inputs some text and enables "Styles and Formatting" dialog by pressing "F11"
    And the user selects "<list_style>" from the toolbar at the top of the dialog
    And the user clicks "modify..." from context menu, and the "Numbering style" dialog pops up
    And the user selects a different numbering style from default one from 'Numbering' list box and clicks "OK" button to close the dialog
    And the user selects some paragraphs and double clicks style "<list_style>" to apply the style
    And the user promotes paragraphs selected to level <level> by clicking the promote button from the toolbar <promote_count> times
    Then the modified numbering is applied to the text successfully
    When the user saves to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as previous step

  Examples:
    | list_style  | level | promote_count |
    | Numbering 1 | 1     | 0              |
    | List 4     | 7     | 6              |
    | List 5     | 9     | 8              |

  Scenario: Create and Modify Defined List
    When the user inputs some text and enables "Styles and Formatting" dialog by pressing "F11"
    And the user clicks any style and selects "New" to create a new paragraph style
    And in 'Organizer' tab, the user inputs "NEW_Paragraph" in the name edit box and clicks 'OK' to close the dialog
    Then a new paragraph style named "NEW_Paragraph" is successfully created in the paragraph style list
    When the user selects "NEW_Paragraph" style in the paragraph style list of "Styles and Formatting" dialog
    And the user clicks "Modify" from context menu and switches to "Outline & Numbering" tab
    And the user selects "Level 1" from "Outline level" list box and "Numbering 1" from "Number Style" list box and clicks 'OK' button to close the dialog
    And the user selects some paragraphs and double clicks style 'NEW_Paragraph' to apply the style
    Then the selected paragraphs are set to default numbering
    When the user saves to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as previous step
