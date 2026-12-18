# Cluster: 124
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 124
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-18_Hide_Show_Sheet_in_SpreadSheet_document.html
Feature: Hide and Show Sheet in Spreadsheet document

  Scenario: Hide and Show Sheet in Spreadsheet document
    Given a new Spreadsheet document
    And I input some values in Sheet1 cell range
    When I hide Sheet1
    Then Sheet1 should be hidden
    And only Sheet2 and Sheet3 should be displayed
    And Sheet2 should be active
    When I save the document
    And I reopen the document
    Then Sheet1 should still be hidden
    And only Sheet2 and Sheet3 should be displayed
    And Sheet2 should be active
    When I show Sheet1
    Then Sheet1 should be displayed
    And all sheets should be in their original state
    When I save the document
    And I reopen the document
    Then all sheets should be displayed as before

