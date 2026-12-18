# Csoport: 71
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Animation Emphasis and Spreadsheet Content Deletion

  Scenario: AOOTest-1784 Check OOXML PowerPoint Bold Flash Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_30.pptx is retrieved from the SVN repository
    When I open the document in Apache OpenOffice Impress
    Then the document should open successfully
    And the Bold Flash Basic Emphasis animation effect should display the same as in MS PowerPoint 2007

  Scenario Outline: AOOTest-713 Verify Delete Contents works for normal contents
    Given a new spreadsheet is created
    And I input <content> into cells
    And I create cell comments for the cells
    And I change the cell properties for the cells
    When I select the cells
    And I delete the contents of the selected cells
    Then the contents should be deleted
    But the cell comments and properties should be kept
    And undo and redo operations should perform properly

    Examples:
      | content |
      | normal texts |
      | numbers |
      | date |
      | time |
      | Boolean value |
      | fraction |
