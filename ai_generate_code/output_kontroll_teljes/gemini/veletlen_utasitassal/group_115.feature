# Csoport: 115
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html

Feature: Spreadsheet Subtotal and Presentation Animation Support

Background:
  Given the application is launched

Scenario: Calculate subtotal using Min function
  Given a new spreadsheet document is created
  And the following data is inserted:
    | Level | Code | No. | Team | Name |
    | BS    | 20   | 4   | B    | Elle |
    | BS    | 20   | 6   | C    | Sweet|
    | BS    | 20   | 2   | A    | Chcomic |
    | CS    | 30   | 5   | A    | Ally |
    | MS    | 10   | 1   | A    | Joker|
    | MS    | 10   | 3   | B    | Kevin |
  When the user selects the cell range including column labels
  And selects Data then Subtotals
  Then the Subtotal dialog appears with 1st Group tab active
  And the Group by combo box defaults to the first column label
  When the user selects a group column
  And selects the column labels to subtotal
  And selects the Min function in the Use function box
  And clicks OK
  Then the subtotal result is displayed in hierarchy
  And the formula bar displays =SUBTOTAL(5,...) for the result cell

Scenario Outline: Verify MS PowerPoint animation compatibility in AOO Impress
  Given the sample document <document_name> is opened in MS PowerPoint 2007
  When the animation is played in MS PowerPoint
  And the same document is opened in AOO
  And the animation is played in AOO Impress
  Then the animation effect in AOO Impress matches MS PowerPoint

  Examples:
    | document_name                      |
    | FFCMS2007FFCSD_Animation_Compress0010.pptx |
