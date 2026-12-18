# Csoport: 91
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style Paragraph Style Management

  Background:
    Given I launch Apache OpenOffice
    And I create a new writer document

  Scenario: AOOTest-200_List_Style-Level_1-add_Paragraph_style
    When I input some text
    And I enable "Styles and Formatting" dialog by "F11"
    And I select "List style" from the tool bar at the top of the dialog
    And I select "Numbering list 1" style
    And I click "modify..." from context menu
    And I select a different numbering style from the "Numbering" list box
    And I click "OK" button to close the dialog
    And I select some text and double click style "Numbering 1" to apply the style
    Then the modified numbering is applied to the text successfully
    And I save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as previously applied

  Scenario: AOOTest-206_List_Style-Level_7-add_Paragraph_style
    When I input some text
    And I enable "Styles and Formatting" dialog by "F11"
    And I select "List style" from the toolbar at the top of the dialog
    And I select "List 4" style
    And I click "modify..." from context menu
    And I select a different numbering style from the "Numbering" list box
    And I click "OK" button to close the dialog
    And I select some paragraphs and double click style "List 4" to apply the style
    And I promote paragraphs selected to level 7 by clicking promote button from tool bar 6 times
    Then the modified numbering is applied to the text successfully
    And I save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as previously applied

  Scenario: AOOTest-208_List_Style-Level_9-add_Paragraph_style
    When I input some text
    And I enable "Styles and Formatting" dialog by "F11"
    And I select "List style" from the toolbar at the top of the dialog
    And I select "List 5" style
    And I click "modify..." from context menu
    And I select a different numbering style from the "Numbering" list box
    And I click "OK" button to close the dialog
    And I select some paragraphs and double click style "List 5" to apply the style
    And I promote paragraphs selected to level 9 by clicking promote button from tool bar 8 times
    Then the modified numbering is applied to the text successfully
    And I save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as previously applied

  Scenario: AOOTest-210_List_Style-defined_list-add_Paragraph_style
    When I input some text
    And I enable "Styles and Formatting" dialog by "F11"
    And I click any style and select "New" to create a new paragraph style
    And I set the name "NEW_Paragraph" in the 'Organizer' tab and click 'OK'
    And I select "NEW_Paragraph" style in the paragraph style list
    And I click "Modify" from context menu and switch to "Outline & Numbering" tab
    And I select "Level 1" from "Outline level" list box
    And I select "Numbering 1" from "Number Style" list box
    And I click 'OK' button to close the dialog
    And I select some paragraphs and double click style "NEW_Paragraph" to apply the style
    And I save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as previously applied
