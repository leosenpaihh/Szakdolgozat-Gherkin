# Csoport: 90
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-620_AutoText_-_Add_path.html
# Teszt: AOOTest-1870_Comments_font_style.html

Feature: AutoText Path Management and OOXML Comment Font Style Support

Scenario: AOOTest-620 AutoText Add Path
Given a new Text Document is created
When the user selects menu Edit - Auto Text
Then the Auto Text dialog pops up
When the user clicks the Path button
Then the Select Paths dialog pops up
When the user clicks Add, selects a path named path1, and confirms with OK
Then path1 is added to the list
When the user reopens the Select Paths dialog
Then path1 exists in the list
When the user clicks Add, adds another path named path2
Then path2 is added to the list
When the user clicks Cancel
Then the Select Paths dialog is closed
When the user reopens the Select Paths dialog
Then path2 is not in the list
When the user adds other paths following the same steps
Then the paths are added successfully
When the user clicks Categories on the Auto Text dialog and selects the Path combo box
Then all paths from the Path dialog are in the list

Scenario: AOOTest-1870 Comments Font Style in OOXML
Given the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx from the OpenOffice test-data repository is opened in MS Word 2007
When the same document is opened in AOO Writer
Then it opens successfully
And the font style of text in comments in AOO Writer matches the display in MS Word 2007
