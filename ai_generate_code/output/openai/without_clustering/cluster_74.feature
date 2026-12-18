# Cluster: 74
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-17_Move_a_sheet_in_SpreadSheet.html
Feature: Move a sheet in a Spreadsheet document

  Background:
    Given I have created a new Spreadsheet document

  Scenario: Move a sheet within the Spreadsheet
    When I input some values in Sheet1 cell ranges
    Then the value can be input successfully, and the content and cell position should be the same as expected
    When I move this Sheet to another position
    Then it is moved successfully, the Sheet moves to the correct position in the Spreadsheet document
    And only this sheet's position gets changed, it will not affect other sheets
    And the sheet name and sheet content should not change after moving
    When I save the document
    Then it saves successfully
    When I reopen the document and check every sheet
    Then I see the same result as in the previous step

# Source: AOOTest-12_Copy_and_paster_a_sheet.html
Feature: Copy and paste a sheet in Spreadsheet

  Background:
    Given a SpreadSheet document is created

  Scenario: Copy and paste a sheet successfully
    When I input some value in Sheet1 cell range
    Then the input should be successful

    When I copy Sheet1 and paste it as a new sheet to another position in this SpreadSheet document
    And I set the name for the new Sheet
    Then the copy and paste of Sheet1 should be successful

    When I save the document
    Then the document should be saved successfully

    When I reopen the document
    Then I should check the copy and paste document
    Then the copy and paste document should be in the correct position in the SpreadSheet document
    And it should have the correct Sheet name
    And the content in the Copy and Paste sheet should be the same

