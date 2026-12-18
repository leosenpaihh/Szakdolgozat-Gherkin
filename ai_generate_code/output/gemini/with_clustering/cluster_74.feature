# Cluster: 74
# AI: GEMINI
# Tesztesetek száma: 2

Feature: SpreadSheet Sheet Management

  Background:
    Given a new SpreadSheet document is created

  Scenario: Move a sheet in SpreadSheet
    Given I input some values in Sheet1 cell ranges
    When I move the sheet to a new position
    Then the sheet moves to the correct position
    And the sheet name and content remain unchanged
    And other sheets are not affected
    When I save the document
    And I reopen the document
    Then the sheet remains in the moved position with the same content

  Scenario: Copy and paste a sheet
    Given I input some values in Sheet1 cell range
    When I copy Sheet1 and paste it as a new sheet at a different position
    And I set a name for the new sheet
    Then the sheet is copied and pasted successfully
    When I save the document
    And I reopen the document
    Then the new sheet exists in the correct position with the correct name
    And the content of the copied sheet matches the original sheet