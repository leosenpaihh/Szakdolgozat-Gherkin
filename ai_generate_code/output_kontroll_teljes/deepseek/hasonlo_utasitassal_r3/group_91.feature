# Csoport: 91
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List style with added paragraph style import and export

  Scenario Outline: List style with added paragraph style can be imported and exported in AOO
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text and enable "Styles and Formatting" dialog by "F11"
    And I select the "List style" from the toolbar at the top of the dialog
    And I select "<style_name>" style
    When I click "modify..." from the context menu and the "Numbering style" dialog pops up
    And I select a different numbering style from the "Numbering" list box and click "OK" to close the dialog
    And I select some paragraphs and double click style "<style_name>" from the "Styles and Formatting" dialog to apply the style
    And I promote the paragraphs to level <level> by clicking the promote button from the toolbar <promote_times> times
    Then the modified numbering is applied to the text successfully
    When I save to an odt file and reopen it with AOO and check the numbering
    Then the text in the document shows the same effect as the previous step

    Examples:
      | style_name       | level | promote_times |
      | Numbering list 1 | 1     | 0             |
      | List 4           | 7     | 6             |
      | List 5           | 9     | 8             |

  Scenario: Defined list with added paragraph style can be imported and exported in AOO
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text and enable "Styles and Formatting" dialog by "F11"
    When I click any style in the dialog and select "New" from the context menu to create a new paragraph style
    And I input "NEW_Paragraph" in the name edit box on the "Organizer" tab and click "OK" to close the dialog
    Then a new paragraph style named "NEW_Paragraph" is successfully created in the paragraph style list
    When I select "NEW_Paragraph" style in the paragraph style list, click "Modify" from the context menu and switch to the "Outline & Numbering" tab
    And I select "Level 1" from the "Outline level" list box and "Numbering 1" from the "Number Style" list box and click "OK" to close the dialog
    And I select some paragraphs and double click style "NEW_Paragraph" from the "Styles and Formatting" dialog to apply the style
    Then the selected paragraphs are set to default numbering
    When I save to an odt file and reopen it with AOO and check the numbering
    Then the text in the document shows the same effect as the previous step
