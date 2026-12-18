# Csoport: 90
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-620_AutoText_-_Add_path.html
# Teszt: AOOTest-1870_Comments_font_style.html

Feature: Auto Text Path Management

Scenario: Add and manage paths in Auto Text
Given a new Text Document
When I select menu Edit then Auto Text
Then the Auto Text dialog pops up
When I click the Path button
Then the Select Paths dialog pops up
When I click the Add button and select a path named path1 and click OK
Then the path1 is added to the list
When I reopen the Select Paths dialog
Then the path1 exists in the list
When I click the Add button and add another path named path2
Then the path2 is added to the list
When I click the Cancel button
Then the Select Paths dialog is closed
When I reopen the Select Paths dialog
Then the path2 is not in the list
When I add other paths
Then they are added successfully
When I click the Categories button on the Auto Text dialog
And I click the combo box Path
Then all paths which are in the Path dialog are in the list

Feature: Comments font style support

Scenario: Check OOXML MS Word support with feature Comments font style
Given a sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx
When I open it in AOO
Then it can be opened successfully
And the font style of text in the comment displays the same between MS Word and AOO Writer
