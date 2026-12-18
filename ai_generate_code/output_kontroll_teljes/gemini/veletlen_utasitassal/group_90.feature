# Csoport: 90
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-620_AutoText_-_Add_path.html
# Teszt: AOOTest-1870_Comments_font_style.html

Feature: Auto Text and Comments Font Style

Scenario: Add and manage paths in Auto Text
Given a new text document is opened
When the user selects Edit then Auto Text
And the user clicks the Path button
And the user adds paths "path1" and "path2" to the list
Then "path1" is present in the list
When the user cancels the Select Paths dialog
And the user reopens the Select Paths dialog
Then "path2" is not in the list
When the user adds paths successfully
And the user checks the Path combo box in the Auto Text Categories dialog
Then all added paths are present in the list

Scenario: Verify comments font style consistency with MS Word
Given the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx is opened in MS Word 2007
When the same document is opened in AOO Writer
Then the font style of the text in the comments displays the same in AOO Writer as in MS Word 2007
