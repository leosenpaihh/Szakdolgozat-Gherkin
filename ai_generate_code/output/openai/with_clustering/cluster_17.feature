# Cluster: 17
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Cell Editability After Switching Validity Cell to Source Cells

  Background: 
    Given the sample file is opened

  Scenario Outline: Verify cells are editable after switching from validity cell to source cells
    Given on sheet1, select a value for Cell F19
    And select F14 (Any cell from Cell F14 to F17)
    When I try to enter the edit mode
    Then verify cells in sheet1 are editable
    And repeat several times

  Examples:
    | Expected Result |
    |                  |
    |                  |