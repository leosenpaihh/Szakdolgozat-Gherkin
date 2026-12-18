# Csoport: 53
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html

Feature: OOXML and Table Creation Support

Scenario: Verify Red Color Teeter Basic Emphasis Animation Effect in OOXML
Given the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn is available
When the user opens the sample document in MS PowerPoint 2007 and plays it by main menu or pressing F5
Then the animation effect is displayed
When the user opens the sample document in AOO
Then it can be opened successfully
When the user plays it by main menu or pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Create Table with Column Header in Section
Given a new Text Document is created
When the user creates a new Section in it
And selects menu Table-)Insert-)Table...
Then the 'Create Table' dialog pops up
When the user checks on 'Column Header' check box
And changes Columns and Rows to '5'
Then the change is successful
When the user checks on 'Repeats at the top of each page'
And changes 'The first (n) rows' to 2
Then the change is successful
When the user clicks OK button
Then the 'Create Table' dialog closes and the table is created in the section successfully
When the user inputs some string in the first two rows
Then the string's style is 'Bold' and the alignment is 'Center'
When the user undoes and redoes some times
Then undo/redo works correctly
