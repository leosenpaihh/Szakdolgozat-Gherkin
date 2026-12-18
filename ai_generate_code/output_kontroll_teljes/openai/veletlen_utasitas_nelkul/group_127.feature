# Csoport: 127
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-268_Extend_Cell_Cell_Comments_Create_Merge__split_cell_after_comment_created.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html

Feature: Cell Comments Management

  Background:
    Given I have a new spreadsheet

  Scenario: Creating and managing cell comments after merging and splitting cells
    When I create comments for some cells in the range C6 to F8
    Then cell comments should be created
    When I select the cell range C6 to F8 and merge them
    Then selected cells should be merged properly
    And cell comment of the merged cell should be the one of the first cell in the original cell range
    When I modify the cell comment of the merged cell
    Then cell comment should be modified
    When I split the merged cell
    Then cell should be split properly
    And cell comments should be deleted except the one of the first cell in the range
    When I undo several times
    Then undo should perform properly
    When I redo several times
    Then redo should perform properly
    When I save and close the file
    When I re-open the file
    Then file should be saved properly

Feature: Animation Effect Support

  Background:
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx

  Scenario: Check Blink Basic Emphasis Animation Effect in AOO
    When I open the sample document in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
