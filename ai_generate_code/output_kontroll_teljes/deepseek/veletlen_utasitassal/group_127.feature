# Csoport: 127
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html

Feature: Cell Comments and Animation Blink Effect

Scenario: Create, merge, split, and undo/redo cell comments
Given a new spreadsheet is created
When comments are created for cells C6 to F8
Then cell comments should be created
When the cell range C6 to F8 is selected and merged
Then the cells should be merged properly
And the cell comment of the merged cell should be the one of the first cell in the original range
When the cell comment of the merged cell is modified
Then the cell comment should be modified
When the merged cell is split
Then the cell should be split properly
And cell comments should be deleted except the one of the first cell in the range
When undo is performed several times and redo is performed several times
Then undo and redo should perform properly
When the file is saved and closed
And the file is re-opened
Then the file should be saved properly

Scenario: Verify Blink Basic Emphasis Animation Effect in OOXML
Given the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx is opened in MS PowerPoint 2007 and played
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it should display the same between MS PowerPoint and AOO Impress
