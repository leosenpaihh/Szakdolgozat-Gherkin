# Cluster: 124
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 124
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-18_Hide_Show_Sheet_in_SpreadSheet_document.html
Feature: Hide/Show Sheet in SpreadSheet document

  Scenario: AOOTest-18 Hide and Show Sheet in SpreadSheet document
    Given a new SpreadSheet document is created
    When input some value in Sheet1 cell range
    Then input successfully
    When hide Sheet1
    Then Sheet1 is hidden, there are only 2 sheets, Sheet2 and Sheet3 displayed in SpreadSheet document, and Sheet2 is active now
    When save the document
    Then document save successfully
    When reopen the document and check Sheet1 and other sheets
    Then same as the hidden state, Sheet1 is hidden and only Sheet2 and Sheet3 are displayed
    When show Sheet1
    Then Sheet1 is displayed now, all sheets are same as before hide sheet
    When save the document
    Then save successfully
    When reopen the document and check all sheets
    Then same as the shown state, all sheets are displayed as before hiding

