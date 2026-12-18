# Cluster: 74
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
Feature: Move a sheet in SpreadSheet

  Scenario: Move a sheet in SpreadSheet document
    Given a new SpreadSheet document is created
    When I input values into Sheet1 cell ranges
    Then the values should be input successfully with content and position as expected
    When I move the sheet to another position
    Then the sheet should move to the correct position
    And only the target sheet position should change without affecting other sheets
    And the sheet name and content should remain unchanged
    When I save the document
    Then the document should save successfully
    When I reopen the document
    Then all sheets should remain in the same state as after the move

# Source: AOOTest-12_Copy_and_paster_a_sheet.html
Feature: Copy and paste a sheet

  Scenario: Copy and paste a sheet in SpreadSheet
    Given I create a SpreadSheet document
    When I input some value in Sheet1 cell range
    And I copy Sheet1 and paste it as a new sheet to another position
    And I set the name for the new sheet
    And I save the document
    Then I reopen the document
    And the copy and paste document should be in the correct position
    And the new sheet should have the correct name
    And the content in the new sheet should be the same as Sheet1

