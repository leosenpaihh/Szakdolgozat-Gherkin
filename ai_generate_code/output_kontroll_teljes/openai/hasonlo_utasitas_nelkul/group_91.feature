# Csoport: 91
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style Management in AOO

  Background:
    Given the user is using Apache OpenOffice

  Scenario: Import and Export List Style of Added Paragraph Style Level 1
    Given the user launches Apache OpenOffice and creates a new writer document
    When the user inputs some text, enables the "Styles and Formatting" dialog by pressing "F11", and selects "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style box
    When the user selects "Numbering list 1" style
    And clicks "modify..." from the context menu, and the "Numbering style" dialog pops up
    And selects a different numbering style from the default one from the 'Numbering' list box, and clicks "OK" button to close the dialog
    When the user selects some text and from 'Styles and Formatting' dialog, double clicks style 'Numbering 1' to apply the style
    Then the modified numbering is applied to the text successfully
    When the user saves the document to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as previous step

  Scenario: Import and Export List Style of Added Paragraph Style Level 7
    Given the user launches Apache OpenOffice and creates a new writer document
    When the user inputs some text, enables the "Styles and Formatting" dialog by pressing "F11", and selects "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When the user selects 'List 4' style
    And clicks "modify..." from the context menu, and the "Numbering style" dialog pops up
    And selects a different numbering style from the default one from the 'Numbering' list box, and clicks "OK" button to close the dialog
    When the user selects some paragraphs and from 'Styles and Formatting' dialog, double clicks style 'List 4' to apply the style
    Then the selected paragraphs are set to default numbering
    When the user promotes paragraphs selected in step 6 to level 7 by clicking the promote button from the toolbar 6 times
    Then the modified numbering is applied to the text successfully
    When the user saves the document to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as the previous step

  Scenario: Import and Export List Style of Added Paragraph Style Level 9
    Given the user launches Apache OpenOffice and creates a new writer document
    When the user inputs some text, enables the "Styles and Formatting" dialog by pressing "F11", and selects "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When the user selects 'List 5' style
    And clicks "modify..." from the context menu, and the "Numbering style" dialog pops up
    And selects a different numbering style from the default one from the 'Numbering' list box, and clicks "OK" button to close the dialog
    When the user selects some paragraphs and from 'Styles and Formatting' dialog, double clicks style 'List 5' to apply the style
    Then the selected paragraphs are set to default numbering
    When the user promotes paragraphs selected in step 6 to level 9 by clicking the promote button from the toolbar 8 times
    Then the modified numbering is applied to the text successfully
    When the user saves the document to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as the previous step

  Scenario: Import and Export Defined List with Added Paragraph
    Given the user launches Apache OpenOffice and creates a new writer document
    When the user inputs some text, and enables the "Styles and Formatting" dialog by pressing "F11"
    Then the "Styles and Formatting" dialog pops up
    When the user clicks any style and from the context menu selects "New" to create a new paragraph style, inputs "NEW_Paragraph" in the name edit box under 'Organizer' tab, and clicks 'OK' to close the dialog
    Then a new paragraph style named "NEW_Paragraph" is successfully created in the paragraph style list
    When the user selects "NEW_Paragraph" style in the paragraph style list of "Styles and Formatting" dialog, clicks "Modify" from the context menu and switches to "Outline & Numbering" tab
    When the user selects "Level 1" from "Outline level" list box, selects "Numbering 1" from "Number Style" list box, and clicks 'OK' button to close the dialog
    When the user selects some paragraphs and from 'Styles and Formatting' dialog, double clicks style 'NEW_Paragraph' to apply the style
    Then the selected paragraphs are set to default numbering
    When the user saves the document to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as the previous step
