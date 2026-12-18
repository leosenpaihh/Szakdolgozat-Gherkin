# Cluster: 132
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 132
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-685_Calculate.html
Feature: Calculate Table Functionality

  Background:
    Given a new spreadsheet application is opened

  Scenario: Verify the basic function of table
    When new a SW, create a table, input '12+23' in cells
    Then it should be successful
    When select the input strings '12+23' and then click 'Tool-)Calculate'
    Then it should calculate without error
    When move focus into the next cell and then press 'Ctrl+V' to paste it
    Then the content should be 35
    When undo/redo some times
    Then it should undo/redo successfully
    When perform manual checks
    Then it should indicate importance

