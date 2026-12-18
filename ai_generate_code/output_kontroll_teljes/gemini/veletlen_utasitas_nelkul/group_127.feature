# Csoport: 127
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html

Feature: Cell comments management in merged and split cells

Scenario: Verify cell comments behavior during merge and split operations
Given a new spreadsheet
When I create comments for cells C6 to F8
Then cell comments should be created
When I select the range C6 to F8 and merge them
Then the selected cells should be merged properly
And the cell comment of the merged cell should be the one from the first cell in the original range
When I modify the cell comment of the merged cell
Then the cell comment should be modified
When I split the merged cell
Then the cell should be split properly
And the cell comments should be deleted except for the one of the first cell in the range
When I perform undo several times
And I perform redo several times
Then undo and redo should perform properly
When I save and close the file
And I re-open the file
Then the file should be saved properly

Feature: Animation Emphasis Blink Effect support

Scenario: Verify Blink Basic Emphasis Animation Effect in AOO
Given the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx is opened in AOO
Then it can be opened successfully
When I play the presentation
Then it displays the same animation effect as in MS PowerPoint 2007
