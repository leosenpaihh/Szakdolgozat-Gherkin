# Csoport: 126
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html

Feature: Spreadsheet Subtotals and Presentation Animation Support

Scenario: Create page breaks between subtotal groups in a spreadsheet
  Given a new spreadsheet document
  And the user has selected a data area for subtotal calculation
  When the user opens the Data Subtotals dialog
  And the user selects a grouping column
  And the user selects columns for calculation
  And the user selects a calculation function
  And the user enables the Page break between groups option in the Options tab
  And the user clicks OK
  Then the subtotal results are displayed in hierarchy
  And a blue page break line is inserted after each subtotal group

Scenario Outline: Verify animation effect compatibility in Impress
  Given a sample presentation document containing a spin animation effect
  When the user opens the document in Apache OpenOffice
  Then the document is opened successfully
  And playing the animation displays the same effect as in <SourceApplication>

  Examples:
    | SourceApplication |
    | MS PowerPoint 2007 |
