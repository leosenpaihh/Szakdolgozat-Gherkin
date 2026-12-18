# Csoport: 54
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet Document Management

  Background: 
    Given a new Spreadsheet document

  Scenario: Remove a sheet from Spreadsheet document
    When I select a sheet and rename it
    Then the sheet name should be renamed successfully
    When I save the document
    Then it should save successfully
    When I reopen the saved document
    Then it should open successfully
    And the sheet name should be the same as changed name

  Scenario: Rename sheet name and save successfully
    When I select a sheet and rename it
    Then the sheet name should be renamed successfully
    When I save the document
    Then it should save successfully
    When I reopen the saved document
    Then it should open successfully
    And the sheet name should be the same as changed name
