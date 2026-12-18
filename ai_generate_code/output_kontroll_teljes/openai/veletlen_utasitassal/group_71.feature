# Csoport: 71
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: AOO Animation and Spreadsheet Functionality Tests

  Background:
    Given I have an apache.org account

  Scenario Outline: Check OOXML (MS PowerPoint) support with Bold Flash Basic Emphasis Animation Effect
    When I open the sample document "<Sample Document>" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as in the screenshot "<Screenshot>"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same animation as in MS PowerPoint

  Examples:
    | Sample Document                                         | Screenshot                                 |
    | FFCMS2007FFCSD_Animation_30.pptx                       | FFCMS2007FFCSD_Animation_30.png          |

  Scenario: Verify Delete Contents works for normal contents
    Given I create a new spreadsheet
    Then a new spreadsheet is created
    When I input contents into some cells
    Then the contents should be input properly
    And I create cell comments for some of these cells
    Then cell comments should be created properly
    And I change text and cell properties for some of these cells
    Then properties should be changed properly
    When I select all cells mentioned in the previous step
    Then the cells are selected
    When I delete contents of selected cells
    Then contents in selected cells should be deleted and cell comments and properties should be kept
    When I undo the delete action
    And I redo the delete action
    Then undo and redo should perform properly
