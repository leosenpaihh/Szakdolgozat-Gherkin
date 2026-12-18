# Cluster: 108
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 108
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-710_Text_to_Columns_different_separators.html
Feature: Text to Columns with Different Separators

  Background:
    Given Launch Apache OpenOffice and create a sc document

  Scenario: Using Tab as a separator
    When Input data into a cell
    And Select the cell and click Data -> Text to Columns
    And Check 'Separated by' and choose Tab
    Then The string is separated into several columns by Tab key in preview window
    And Click OK
    Then The string is correctly separated into columns

  Scenario: Using other separators
    When Repeat the above steps and choose other keys such as Comma, Semicolon, Space, or customized key
    Then The string can be correctly separated into columns

  Scenario: Merging delimiters
    When Check Merge delimiters
    Then The same separators should be merged

  Scenario: Undo and Redo
    When Undo * Redo
    Then Work correctly

  Scenario: Saving and reopening document
    When Save and close document then reopen
    Then The separated columns are saved

