# Csoport: 176
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html

Feature: Spreadsheet and Footnotes Functionality

  Background: 
    Given a user has a valid Apache OpenOffice installation

  Scenario Outline: Validate Spreadsheet Document Functionality
    Given the user creates a new spreadsheet document
    Then the spreadsheet document should be created successfully
    When the user selects a sheet and renames it to "<sheetName>"
    Then the sheet name should be renamed successfully
    When the user saves the document
    Then the document should be saved successfully
    When the user reopens the saved document
    Then the sheet name should be the same as "<expectedSheetName>"

    Examples:
      | sheetName | expectedSheetName |
      | NewSheet  | NewSheet          |

  Scenario: Validate Footnotes and Endnotes in AOO
    Given the user has an apache.org account to access sample documents
    When the user opens the sample document from the provided URL in MS Word 2007
    Then the document should open successfully
    When the user opens the same document in AOO
    Then the document should also open successfully
    When the user checks the bookmark as cross reference in both applications
    Then the display should be the same in both applications
