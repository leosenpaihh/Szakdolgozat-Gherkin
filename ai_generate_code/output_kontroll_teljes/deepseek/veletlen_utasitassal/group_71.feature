# Csoport: 71
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Animation Emphasis Bold Flash Effect OOXML Support
  Scenario: Verify Bold Flash Basic Emphasis Animation Effect in OOXML document
    Given a sample document FFCMS2007FFCSD_Animation_30.pptx is available
    When the document is opened in AOO
    Then it can be opened successfully
    When the document is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify Delete Contents works properly for normal contents
    Given a new spreadsheet is created
    When contents including normal texts, numbers, date, time, Boolean value, and fraction are input into some cells
    Then contents should be input properly
    When cell comments are created for some of the cells
    Then cell comments should be created properly
    When text and cell properties are changed for some of the cells
    Then properties should be changed properly
    When all cells mentioned above are selected
    Then cells are selected
    When contents of selected cells are deleted
    Then contents in selected cells should be deleted and cell comments and properties should be kept
    When undo is performed
    Then undo should perform properly
    When redo is performed
    Then redo should perform properly
