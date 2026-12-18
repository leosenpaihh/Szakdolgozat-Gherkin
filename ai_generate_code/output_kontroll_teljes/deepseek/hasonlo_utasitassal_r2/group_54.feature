# Csoport: 54
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet sheet management

  Scenario: Rename a sheet and verify after reopening
    Given a new Spreadsheet document is created
    When a sheet is selected and renamed
    And the document is saved
    And the saved document is reopened
    Then the sheet name should match the renamed name

  Scenario: Remove a sheet from a Spreadsheet document
    Given a new Spreadsheet document is created
    When a sheet is selected and renamed
    And the document is saved
    And the saved document is reopened
    Then the sheet name should match the renamed name
