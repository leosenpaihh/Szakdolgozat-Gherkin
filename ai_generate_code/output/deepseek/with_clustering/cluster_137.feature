# Cluster: 137
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 137
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-281_Extend_Text__Cell_Properties_Font_CTL_font_Font_size.html
Feature: Apply and modify text and cell font properties including CTL font properties

Background:
Given AOO is installed under a certain locale
And Launch AOO
And Check on 'Show UI elements for Bi-Directional writing' in 'Tools -> Option -> Language Settings -> Languages' to show CTL font properties in Text and Cell Properties dialog

Scenario: Verify that text and cell properties can be applied and modified properly for font and CTL font properties
When New a spreadsheet
Then New spreadsheet is created
When Input texts including CTL characters and Western characters into a cell, then select the cell
And Enter 'Format Cells' dialog then active Font tab page
And Change font size of Western text font, then click OK button
Then Only Western characters are changed
When Enter 'Format Cells' dialog and change font size of CTL font, then click OK button
Then Only CTL characters are changed
When Repeat steps 3 to 5 several times, try different font properties
Then Ditto
When Enter 'Format Cells' dialog and change font size of Western text font and CTL font, then click OK button
Then Properties of Western characters and CTL characters are applied respectively
When Undo several times, then redo several times
Then Undo and redo should perform properly
When Save and close file
And Re-open the file and check
Then Applied font properties should be saved properly

