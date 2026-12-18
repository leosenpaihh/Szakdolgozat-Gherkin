# Csoport: 91
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style Import and Export

  Scenario: AOOTest-200 Add List Style to Paragraph Style at Level 1
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text and enable "Styles and Formatting" dialog by "F11" and select "List style" from the tool bar at the top of the dialog
    Then many styles will be shown in the style box
    When select "Numbering list 1" style
    And click "modify..." from context menu and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box and click "OK" button to close the dialog
    And select some text and from 'Styles and Formatting' dialog double click style 'Numbering 1' to apply the style
    Then the modified numbering in step 4 is applied to the text successfully
    When save to odt file and reopen it with AOO and check the numbering
    Then the text in the document shown same effect with step 6

  Scenario: AOOTest-206 Add List Style to Paragraph Style at Level 7
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text and enable "Styles and Formatting" dialog by "F11" and select the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When select 'List 4' style
    And click "modify..." from context menu and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box and click "OK" button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog double click style 'List 4' to apply the style
    Then the selected paragraphs are set default numbering
    When promote paragraphs selected in step 6 to level 7 by clicking promote button from tool bar 6 times
    Then the modified numbering in step 5 is applied to the text successfully
    When save to odt file and reopen it with AOO and check the numbering
    Then the text in the document shown same effect with previous step

  Scenario: AOOTest-208 Add List Style to Paragraph Style at Level 9
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text and enable "Styles and Formatting" dialog by "F11" and select the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When select 'List 5' style
    And click "modify..." from context menu and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box and click "OK" button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog double click style 'List 5' to apply the style
    Then the selected paragraphs are set default numbering
    When promote paragraphs selected in step 6 to level 9 by clicking promote button from tool bar 8 times
    Then the modified numbering in step 5 is applied to the text successfully
    When save to odt file and reopen it with AOO and check the numbering
    Then the text in the document shown same effect with previous step

  Scenario: AOOTest-210 Add Defined List to Paragraph Style
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text and enable "Styles and Formatting" dialog by "F11"
    Then "Styles and Formatting" dialog pop up
    When click any style and from context menu select "New" to create a new paragraph style and in 'Organizer' tab input "NEW_Paragraph" in name edit box and click 'OK' to close the dialog
    Then a new paragraph style named "NEW_Paragraph" successfully create in the paragraph style list
    When select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog and click "Modify" from context menu and switch to "Outline & Numbering" tab
    And select "Level 1" from "Outline level" list box and select "Numbering 1" from "Number Style" list box and click 'OK' button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog double click style 'NEW_Paragraph' to apply the style
    Then the selected paragraphs are set default numbering
    When save to odt file and reopen it with AOO and check the numbering
    Then the text in the document shown same effect with previous step
