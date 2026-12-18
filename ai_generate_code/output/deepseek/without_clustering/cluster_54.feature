# Cluster: 54
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
Feature: Remove a sheet from SpreadSheet document

  Scenario: Remove a sheet from SpreadSheet document
    Given New a SpreadSheet document
    Then The SpreadSheet document create successfully
    When Select a Sheet, then rename the Sheet name
    Then The Sheet name renamed successfully.
    When Save the document 
    Then Save successfully
    When Reopen the saved document, verify the sheet name
    Then Open the document successfully, the sheet name shoud same as changed name in step 2

# Source: AOOTest-10_Rename_Sheet_name.html
Feature: Rename sheet name and verify persistence

  Scenario: Rename a sheet name and confirm it is saved successfully
    Given a new Spreadsheet document is created successfully
    When a sheet is selected and its name is renamed
    Then the sheet name is renamed successfully
    When the document is saved
    Then the document is saved successfully
    When the saved document is reopened
    Then the document opens successfully
    And the sheet name matches the renamed name from the earlier step

