# Cluster: 54
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
Feature: Remove a sheet from a SpreadSheet document

  Background:
    Given a new SpreadSheet document

  Scenario: Successfully remove a sheet from the SpreadSheet document
    When the user selects a sheet
    And renames the sheet name
    Then the sheet name should be renamed successfully
    When the document is saved
    Then it should save successfully
    When the saved document is reopened
    Then the sheet name should be the same as the changed name in the previous step
    And the document should open successfully

# Source: AOOTest-10_Rename_Sheet_name.html
Feature: Rename Sheet Name

  Background:
    Given New a SpreadSheet document
    And The SpreadSheet document create successfully

  Scenario: Rename and verify sheet name
    When Select a Sheet, then rename the Sheet name
    Then The Sheet name renamed successfully.
    When Save the document 
    Then Save successfully
    When Reopen the saved document, verify the sheet name
    Then Open the document successfully, the sheet name should same as changed name in step 2

