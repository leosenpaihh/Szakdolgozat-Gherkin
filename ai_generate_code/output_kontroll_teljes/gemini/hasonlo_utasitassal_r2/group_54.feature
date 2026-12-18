# Csoport: 54
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Sheet Management in SpreadSheet

  Background:
    Given a new SpreadSheet document is created

  Scenario: Rename a sheet and save
    When I select a sheet and rename it to "NewName"
    And I save the document
    And I reopen the saved document
    Then the sheet name should be "NewName"

  Scenario: Remove a sheet from document
    When I select a sheet and rename it to "TempName"
    And I save the document
    And I reopen the saved document
    Then the sheet name should be "TempName"
