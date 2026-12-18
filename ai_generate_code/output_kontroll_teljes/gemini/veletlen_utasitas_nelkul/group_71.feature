# Csoport: 71
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: AOOTest-1784 Animation Emphasis Basic Bold Flash Effect
Scenario: Check OOXML MS PowerPoint support with feature Bold Flash Basic Emphasis Animation Effect in AOO
Given a sample document FFCMS2007FFCSD_Animation_30.pptx from svn
When I open the document in MS PowerPoint 2007
And I play the animation
And I open the document in AOO
Then it can be opened successfully
And it displays the same animation effect as MS PowerPoint

Feature: AOOTest-713 Extend Cell Delete Contents
Scenario: Verify that Delete Contents works for normal contents only
Given a new spreadsheet
When I input normal texts, numbers, date, time, Boolean value, and fraction into cells
And I create cell comments for those cells
And I change text and cell properties for those cells
And I select those cells
And I delete the contents of the selected cells
Then the contents should be deleted
And the cell comments and properties should be kept
When I undo the action
And I redo the action
Then undo and redo should perform properly
