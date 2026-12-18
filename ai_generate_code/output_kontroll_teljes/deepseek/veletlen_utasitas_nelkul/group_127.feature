# Csoport: 127
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html

Feature: Cell comments handling when merging and splitting cells

  Scenario: Create, merge, split cells with comments and verify comment behavior
    Given a new spreadsheet is created
    When comments are created for cells C6 to F8
    Then cell comments should be created
    When the cell range C6 to F8 is selected and merged
    Then selected cells should be merged properly
    And the cell comment of the merged cell should be the one from the first cell in the original range
    When the cell comment of the merged cell is modified
    Then the cell comment should be modified
    When the merged cell is split
    Then the cell should be split properly
    And cell comments should be deleted except the one from the first cell in the range
    When undo is performed several times and then redo several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the file should be saved properly

Feature: OOXML Blink Basic Emphasis Animation Effect support

  Scenario: Verify Blink Basic Emphasis Animation Effect in AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
