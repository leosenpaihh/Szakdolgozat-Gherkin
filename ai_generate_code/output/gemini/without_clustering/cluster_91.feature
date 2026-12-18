# Cluster: 91
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
Feature: List Style Level 1 add Paragraph style

  Background:
    Given I launch Apache OpenOffice
    And I create a new writer document

  Scenario: Import and export of modified list style
    Given I input some text
    And I enable "Styles and Formatting" dialog by "F11"
    And I select "List style" from the tool bar at the top of the dialog
    Then many styles will be shown in the style box
    When I select "Numbering list 1" style
    And I click "modify..." from context menu
    Then the "Numbering style" dialog pop up
    When I select a different numbering style from default one from "Numbering" list box
    And I click "OK" button to close the dialog
    And I select some text
    And from "Styles and Formatting" dialog I double click style "Numbering 1" to apply the style
    Then the modified numbering is applied to the text successfully
    When I save to odt file
    And I reopen it with AOO
    Then the text in the document shows the same effect as applied in the style

# Source: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
Feature: List Style Level 7 with Paragraph Style

  Scenario: Verify list style with added paragraph style can be imported and exported in AOO
    Given launch Apache OpenOffice, and new a writer document
    And input some text, and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
    When select 'List 4' style
    And click "modify..." from context menu, and the "Numbering style" dialog pop up
    And select a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
    And select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 4' to apply the style
    And promote paragraphs selected to level 7 by clicking promote button from tool bar 6 times
    And save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shown same effect with previous step

# Source: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
Feature: List style level 9 add paragraph style

  Scenario: The list style of added paragraph style can be exported and imported in AOO
    Given launch Apache OpenOffice and new a writer document
    When input some text,and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
    And Select 'List 5' style
    And click "modify..." from context menu, and the "Numbering style" dialog pop up,
    And Selelct a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
    And Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 5' to apply the style
    And Promote paragraphs selected in step 6 to level 9 by clicking promote button from tool bar 8 times
    And Save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shown same effect with previous step

# Source: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html
Feature: List Style defined list add Paragraph style

Scenario: The defined list with added paragraph can be imported and exported in AOO
Given launch Apache OpenOffice and new a writer document
Then new successfully
When input some text,and enable "Styles and Formatting" dialog by "F11"
Then "Styles and Formatting" dialog pop up
When click any style and from context menu select "New" to create a new paragraph style, in 'Organizer' tab input "NEW_Paragraph" in name edit box, click 'OK' to close the dialog
Then A new paragraph style named "NEW_Paragraph" successfully create in the paragraph style list
When Select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog, click "Modify" from context menu and switch to "Outline & Numbering" tab
And select "Level 1" from "Outline level" list box, select "Numbering 1" from "Number Style" list box, click 'OK' button to close the dialog
And Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'NEW_Paragraph' to apply the style
Then The selected paragraphs are set default numbering
When Save to odt file and reopen it with AOO, and check the numbering
Then the text in the document shown same effect with previous step

