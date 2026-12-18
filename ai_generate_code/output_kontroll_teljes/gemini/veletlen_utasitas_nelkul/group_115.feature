# Csoport: 115
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html

Feature: Data Subtotals Min Function and Animation Effect Compatibility

Scenario: Verify Min function calculation in Subtotals
Given the application is launched
And a new spreadsheet document is created
When the following data is inserted:
| Level | Code | No. | Team Name |
| BS | 20 | 4 | B Elle |
| BS | 20 | 6 | C Sweet |
| BS | 20 | 2 | A Chcomic |
| CS | 30 | 5 | A Ally |
| MS | 10 | 1 | A Joker |
| MS | 10 | 3 | B Kevin |
And the cell range for subtotals is selected
And the Data Subtotals dialog is opened
And a column is selected in the Group by combo box
And a check box in the Calculate subtotals for box is selected
And the function Min is selected in the Use function box
And the OK button is clicked
Then the subtotal result is displayed in hierarchy
And the formula bar displays =SUBTOTAL(5,...) when the result cell is selected

Scenario: Verify Compress Entrance Animation Effect in Impress
Given a sample document FFCMS2007FFCSD_Animation_Compress0010.pptx is available
When the document is opened in AOO
Then the document opens successfully
When the animation is played
Then the animation effect in AOO Impress matches MS PowerPoint 2007
