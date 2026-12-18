# Cluster: 107
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 107
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-20_Link_Sheet_from_other_file.html
Feature: Link sheet from other file

  Background:
    Given a new Spreadsheet document SC1
    When I input some value and formula in every sheet
    And I save it to file and close it
    Then it should save and close successfully

  Scenario: Linking sheets with different link modes
    Given a new Spreadsheet document SC2
    When I insert 3 new sheets into SC2
    And I link them to SC1 Sheet with modes NONE, VALUE, and NORMAL
    Then the sheets should link successfully

  Scenario: Saving and reopening the document
    Given I save the document SC2
    When I reopen the document
    Then it should be the same as step 2

  Scenario: Updating the link after changing the formula
    Given I change the formula in SC1 and close it
    When I open SC2 document and update the link
    Then the result should update correctly

