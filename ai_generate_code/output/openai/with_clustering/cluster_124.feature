# Cluster: 124
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 124
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-18_Hide_Show_Sheet_in_SpreadSheet_document.html
Feature: Hide/Show Sheet in SpreadSheet document

  Background: 
    Given New a SpreadSheet document
    And Input some value in Sheet1 cell range

  Scenario: Hide and show a sheet in a spreadsheet document
    When Hide Sheet1
    Then Sheet1 Hide, there are only 2 Sheet, Sheet 2 and Sheet3 display in SpreadSheet Document, and Sheet2 active now
    And Save the document
    Then Document save successfully
    When Reopen the document, Check Sheet1 and other Sheet
    Then Same as step 3
    When Show Sheet1
    Then Sheet1 display now, all sheet is same as before hide sheet
    And Save the document
    Then Save successfully
    When Reopen the document, check all sheet
    Then Save as step 6

