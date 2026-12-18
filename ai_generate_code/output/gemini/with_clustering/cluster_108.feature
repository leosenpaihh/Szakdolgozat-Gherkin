# Cluster: 108
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 108
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-710_Text_to_Columns_different_separators.html
Feature: Text to Columns with different separators

  Background:
    Given I launch Apache OpenOffice and create a spreadsheet document

  Scenario Outline: Verify text separation using different delimiters
    Given I input data into a cell
    When I select the cell and click Data then Text to Columns
    And I check Separated by and choose <separator>
    Then the string is separated into several columns by <separator> in preview window
    When I click OK
    Then the string is correctly separated into columns

    Examples:
      | separator  |
      | Tab        |
      | Comma      |
      | Semicolon  |
      | Space      |
      | customized |

  Scenario: Verify Merge delimiters and persistence functionality
    Given I have separated text in columns
    When I check Merge delimiters
    Then the same separators should be merged
    When I perform Undo and Redo
    Then the operations should work correctly
    When I save and close the document
    And I reopen the document
    Then the separated columns should be saved

