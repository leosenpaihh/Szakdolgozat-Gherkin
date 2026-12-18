# Cluster: 54
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
Feature: Remove a sheet from SpreadSheet document

  Scenario: Rename and verify sheet name in a SpreadSheet document
    Given a new SpreadSheet document is created
    When I select a sheet and rename it
    Then the sheet name is renamed successfully
    And I save the document successfully
    When I reopen the saved document
    Then the sheet name should be the same as the changed name

# Source: AOOTest-10_Rename_Sheet_name.html
Feature: Rename Sheet name

  Scenario: Rename sheet name and make sure it can be saved successfully
    Given a new SpreadSheet document
    When I select a sheet and rename the sheet name
    And I save the document
    Then the document should be saved successfully
    When I reopen the saved document
    Then the sheet name should match the name changed in the rename step

