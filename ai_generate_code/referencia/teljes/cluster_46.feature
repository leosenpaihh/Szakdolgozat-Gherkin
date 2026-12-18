# Cluster: 46
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 46

# Source: AOOTest-2180_Install_AOO_on_Mac.html
    Scenario: AOOTest-2180 Install AOO on Mac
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
