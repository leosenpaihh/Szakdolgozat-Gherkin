# Cluster: 91
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 4

Feature: Cluster 91

# Source: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
    Scenario: AOOTest-200 List Style-Level 1-add Paragraph style
        Given launch Apache OpenOffice,new a writer document
        Then new successfully
        When input some text,enable "Styles and Formatting" dialog by "F11", and select "List style" from the tool bar at the top of the dialog
        Then many styles will be shown in the style box
        When select "Numbering list 1" style
        When click "modify..." from context menu, and the "Numbering style" dialog pop up,
        When Selelct a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
        When Select some text and from 'Styles and Formatting' dialog, double click style 'Numbering 1' to apply the style
        Then The modified numbering in step 4 is applied to the text successfully,
        When Save to odt file and reopen it with AOO, and check the numbering
        Then the text in the document shown same effect with step 6

# Source: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
    Scenario: AOOTest-206 List Style-Level 7-add Paragraph style
        Given launch Apache OpenOffice, and new a writer document
        Then new successfully
        When input some text,and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
        Then many styles will be shown in the style list box
        When select 'List 4' style
        When click "modify..." from context menu, and the "Numbering style" dialog pop up,
        When Selelct a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
        When Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 4' to apply the style
        Then The selected paragraphs are set default numbering
        When Promote paragraphs selected in step 6 to level 7 by clicking promote button from tool bar 6 times
        Then The modified numbering in step 5 is applied to the text successfully,
        When Save to odt file and reopen it with AOO, and check the numbering
        Then the text in the document shown same effect with previous step

# Source: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
    Scenario: AOOTest-208 List Style-Level 9-add Paragraph style
        Given launch Apache OpenOffice and new a writer document
        Then new successfully
        When input some text,and enable "Styles and Formatting" dialog by "F11", select the "List style" from the toolbar at the top of the dialog
        Then many styles will be shown in the style list box
        When Select 'List 5' style
        When click "modify..." from context menu, and the "Numbering style" dialog pop up,
        When Selelct a different numbering style from default one from 'Numbering' list box, and click "OK" button to close the dialog
        When Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 5' to apply the style
        Then The selected paragraphs are set default numbering
        When Promote paragraphs selected in step 6 to level 9 by clicking promote button from tool bar 8 times
        Then The modified numbering in step 5 is applied to the text successfully,
        When Save to odt file and reopen it with AOO, and check the numbering
        Then the text in the document shown same effect with previous step

# Source: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html
    Scenario: AOOTest-210 List Style-defined list-add Paragraph style
        Given launch Apache OpenOffice and new a writer document
        Then new successfully
        When input some text,and enable "Styles and Formatting" dialog by "F11"
        Then "Styles and Formatting" dialog pop up
        When click any style and from context menu select "New" to create a new paragraph style, in 'Organizer' tab input "NEW_Paragraph" in name edit box, click 'OK' to close the dialog
        Then A new paragraph style named "NEW_Paragraph" successfully create in the paragraph style list
        When Select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog, click "Modify" from context menu and switch to "Outline & Numbering" tab
        When select "Level 1" from "Outline level" list box, select "Numbering 1" from "Number Style" list box, click 'OK' button to close the dialog
        When Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'NEW_Paragraph' to apply the style
        Then The selected paragraphs are set default numbering
        When Save to odt file and reopen it with AOO, and check the numbering
        Then the text in the document shown same effect with previous step
