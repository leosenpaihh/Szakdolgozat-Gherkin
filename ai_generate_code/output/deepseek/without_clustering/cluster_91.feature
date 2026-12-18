# Cluster: 91
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
Feature: List Style Level 1 Add Paragraph Style

  Scenario: Import and export of added paragraph style with list style
    Given launch Apache OpenOffice and create a new writer document
    Then the document is created successfully
    When input some text and enable "Styles and Formatting" dialog by pressing "F11"
    And select "List style" from the toolbar at the top of the dialog
    Then many styles are shown in the style box
    When select "Numbering list 1" style
    And click "modify..." from the context menu to open the "Numbering style" dialog
    And select a different numbering style from the default one in the "Numbering" list box
    And click "OK" to close the dialog
    And select some text and double click style "Numbering 1" from the "Styles and Formatting" dialog to apply the style
    Then the modified numbering from the previous step is applied to the text successfully
    When save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as when the style was applied

# Source: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
Feature: List Style Level 7 with Added Paragraph Style Import and Export

Scenario: Verify list style with added paragraph style can be imported and exported in AOO
Given launch Apache OpenOffice and create a new writer document
Then the document is created successfully
When input some text and enable "Styles and Formatting" dialog by pressing "F11"
And select the "List style" from the toolbar at the top of the dialog
Then many styles will be shown in the style list box
When select 'List 4' style
And click "modify..." from the context menu
Then the "Numbering style" dialog pops up
When select a different numbering style from the default one from the 'Numbering' list box
And click the "OK" button to close the dialog
When select some paragraphs and from 'Styles and Formatting' dialog double click style 'List 4' to apply the style
Then the selected paragraphs are set to default numbering
When promote the paragraphs selected in the previous step to level 7 by clicking the promote button from the toolbar 6 times
Then the modified numbering is applied to the text successfully
When save to an odt file and reopen it with AOO
And check the numbering
Then the text in the document shows the same effect as the previous step

# Source: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
Feature: List Style Level 9 Add Paragraph Style

  Scenario: Export and import list style of added paragraph style in AOO
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text, and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When Select 'List 5' style
    And click "modify..." from context menu, and the "Numbering style" dialog pop up
    And Select a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
    And Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 5' to apply the style
    Then The selected paragraphs are set default numbering
    When Promote paragraphs selected in step 6 to level 9 by clicking promote button from tool bar 8 times
    Then The modified numbering in step 5 is applied to the text successfully
    When Save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shown same effect with previous step

# Source: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html
Feature: List Style-defined list add Paragraph style

  Scenario: The defined list with added paragraph can be imported and exported in AOO
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text and enable "Styles and Formatting" dialog by "F11"
    Then "Styles and Formatting" dialog pop up
    When click any style and from context menu select "New" to create a new paragraph style, in 'Organizer' tab input "NEW_Paragraph" in name edit box, click 'OK' to close the dialog
    Then A new paragraph style named "NEW_Paragraph" successfully create in the paragraph style list
    When Select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog, click "Modify" from context menu and switch to "Outline & Numbering" tab
    And select "Level 1" from "Outline level" list box, select "Numbering 1" from "Number Style" list box, click 'OK' button to close the dialog
    And Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'NEW_Paragraph' to apply the style
    Then The selected paragraphs are set default numbering
    When Save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shown same effect with previous step

