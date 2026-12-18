# Csoport: 90
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-620_AutoText_-_Add_path.html
# Teszt: AOOTest-1870_Comments_font_style.html

Feature: Auto Text Path Management

Scenario: AOOTest-620 AutoText - Add path
Given a new Text Document is created
When the user selects menu Edit -> Auto Text
Then the Auto Text dialog pops up
When the user clicks the Path button
Then the Select Paths dialog pops up
When the user clicks the Add button, selects a path named path1, and clicks OK
Then the path1 is added to the list
When the user reopens the Select Paths dialog
Then the path1 exists in the list
When the user clicks the Add button and adds another path named path2
Then the path2 is added to the list
When the user clicks the Cancel button
Then the Select Paths dialog is closed
When the user reopens the Select Paths dialog
Then the path2 is not in the list
When the user repeats adding paths and adds other paths
Then the paths are added successfully
When the user clicks the Categories button on the Auto Text dialog and clicks the combo box Path
Then all paths which are in the Path dialog are in the list

Feature: Comments Font Style OOXML Support

Scenario: AOOTest-1870 Comments font style
Given the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx is opened in MS Word 2007
When the sample document is opened in AOO
Then it can be opened successfully
When the font style of text in comment in MS Word 2007 and AOO Writer is checked
Then it displays the same between MS Word and AOO Writer
