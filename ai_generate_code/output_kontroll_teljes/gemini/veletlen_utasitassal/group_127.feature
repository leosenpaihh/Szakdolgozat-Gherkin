# Csoport: 127
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html

Feature: Spreadsheet Cell Comment Management and Presentation Compatibility

  Scenario: Merge and split cells with comments in a spreadsheet
    Given a new spreadsheet is created
    When I create comments for cells "C6" through "F8"
    Then the cell comments should be created
    When I merge the selected cell range
    Then the cells should be merged properly
    And the merged cell should contain the comment from the first cell in the original range
    When I modify the cell comment of the merged cell
    Then the cell comment should be modified
    When I split the merged cell
    Then the cells should be split properly
    And the cell comments should be deleted except for the one belonging to the first cell in the range
    When I perform undo and redo multiple times
    Then the undo and redo actions should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved and opened properly

  Scenario: Verify Blink Basic Emphasis Animation Effect compatibility
    Given an OOXML sample document "FFCMS2007FFCSD_Animation_Blink0010.pptx"
    When I open the document in AOO Impress
    Then it should be opened successfully
    When I play the presentation
    Then it should display the animation effect identically to MS PowerPoint 2007
