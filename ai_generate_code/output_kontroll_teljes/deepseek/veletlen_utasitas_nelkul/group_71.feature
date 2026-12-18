# Csoport: 71
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Animation Emphasis Basic Bold Flash Effect Support

  Scenario: Check OOXML MS PowerPoint support with Bold Flash Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When open the sample document FFCMS2007FFCSD_Animation_ 30.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5 and see animation effect
    Then open it in AOO
    And it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

Feature: Delete Contents Works Properly for Normal Contents

  Scenario: Verify that Delete Contents works properly for normal contents
    Given a new spreadsheet is created
    When input contents including normal texts, numbers, date, time, Boolean value, fraction into some cells
    Then contents should be input properly
    When create cell comments for some of the cells mentioned above
    Then cell comments should be created properly
    When change text and cell properties for some of the cells mentioned above
    Then properties should be changed properly
    When select all cells mentioned in step 2
    Then cells are selected
    When delete contents of selected cells
    Then contents in selected cells should be deleted and cell comments and properties should be kept
    When undo then redo
    Then undo and redo should perform properly
