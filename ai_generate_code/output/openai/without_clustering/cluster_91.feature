# Cluster: 91
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
Feature: List style management in Apache OpenOffice

  Background:
    Given launch Apache OpenOffice and create a new writer document
    And the document has been created successfully

  Scenario: Import and export paragraph style with list style
    When input some text
    And enable "Styles and Formatting" dialog by "F11"
    And select "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style box
    When select "Numbering list 1" style
    And click "modify..." from the context menu
    Then the "Numbering style" dialog pops up
    When select a different numbering style from default one from 'Numbering' list box
    And click "OK" button to close the dialog
    When select some text and from 'Styles and Formatting' dialog, double click style 'Numbering 1' to apply the style
    Then the modified numbering from step 4 is applied to the text successfully
    When save to odt file
    And reopen it with AOO
    Then check the numbering
    And the text in the document shows the same effect as in step 6

# Source: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
Feature: List Style with Added Paragraph Style

  Background:
    Given the user launches Apache OpenOffice and creates a new writer document

  Scenario: Import and export list style with added paragraph style
    When the user inputs some text and enables the "Styles and Formatting" dialog by pressing "F11"
    And the user selects the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box

    When the user selects 'List 4' style
    And the user clicks "modify..." from the context menu
    Then the "Numbering style" dialog pops up

    When the user selects a different numbering style from the default one in the 'Numbering' list box
    And the user clicks the "OK" button to close the dialog
    Then the selected paragraphs are set with default numbering

    When the user promotes the selected paragraphs to level 7 by clicking the promote button from the toolbar 6 times
    Then the modified numbering is applied to the text successfully

    When the user saves the document to an odt file and reopens it with AOO
    Then the text in the document shows the same effect as in the previous step

    And the user reviews the manual
    Then the importance is noted

# Source: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
Feature: Export and import list style of added paragraph style in AOO

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario: Verify list style of added paragraph style can be exported and imported
    When the user inputs some text and enables the "Styles and Formatting" dialog by pressing "F11"
    And the user selects the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When the user selects 'List 5' style
    And the user clicks "modify..." from the context menu
    Then the "Numbering style" dialog pops up
    When the user selects a different numbering style from the 'Numbering' list box and clicks the "OK" button to close the dialog
    When the user selects some paragraphs and double clicks style 'List 5' to apply the style from the 'Styles and Formatting' dialog
    Then the selected paragraphs are set to default numbering
    When the user promotes the paragraphs selected to level 9 by clicking the promote button from the toolbar 8 times
    Then the modified numbering from the previous step is applied to the text successfully
    When the user saves the document as an ODT file and reopens it with AOO
    Then the text in the document shows the same effect as in the previous step

# Source: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html
Feature: Import and export defined list with added paragraph style in AOO

  Background: 
    Given launch Apache OpenOffice and new a writer document
    And input some text, and enable "Styles and Formatting" dialog by "F11"

  Scenario: Adding and applying a new paragraph style 
    When click any style and from context menu select "New" to create a new paragraph style
      And in 'Organizer' tab input "NEW_Paragraph" in name edit box 
      And click 'OK' to close the dialog
    Then A new paragraph style named "NEW_Paragraph" successfully created in the paragraph style list
    
    When select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog
      And click "Modify" from context menu 
      And switch to "Outline & Numbering" tab
    Then select "Level 1" from "Outline level" list box
      And select "Numbering 1" from "Number Style" list box
      And click 'OK' button to close the dialog
      
    When select some paragraphs and from 'Styles and Formatting' dialog, double click style 'NEW_Paragraph' to apply the style
    Then the selected paragraphs are set to default numbering

    When save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as previous step

