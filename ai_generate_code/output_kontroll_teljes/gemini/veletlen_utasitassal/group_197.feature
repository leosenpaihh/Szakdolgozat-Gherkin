# Csoport: 197
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
# Teszt: AOOTest-1813_Text_background_color.html

Feature: Spreadsheet and Document Management Functionality

Background:
Given the application is launched
And a new document is created

Scenario: Calculate subtotals using Average function
Given the spreadsheet contains data:
| Level | Code | No. | Team Name |
| BS | 20 | 4 | B Elle |
| BS | 20 | 6 | C Sweet |
| BS | 20 | 2 | A Chcomic |
| CS | 30 | 5 | A Ally |
| MS | 10 | 1 | A Joker |
| MS | 10 | 3 | B Kevin |
When I select the data range
And I open the Data Subtotals dialog
And I group by a selected column label
And I select the column to calculate subtotals for
And I set the function to Average
And I click OK
Then the subtotal result is displayed in hierarchy
And the formula bar displays =SUBTOTAL(1,...) for the subtotal cell

Scenario Outline: Sort options with multiple data sets
Given I have input data into the document
When I set focus in the data range and open the Sort dialog
And I select Sort by <Column> in <Order> order
Then the data is sorted accordingly
And undo and redo operations work correctly
Examples:
| Column | Order |
| 1      | Ascending |

Scenario: Verify sort parameters persistence
Given I have sorted two different data ranges in the same sheet
When I open the Sort dialog
Then the latter created sort parameter overwrites the prior sort parameter
And the document can be saved and reopened without losing sort results or parameters

Scenario: Text background color support in OOXML
Given I have a sample OOXML document with text background color
When I open the document in AOO
Then it opens successfully
And the character styles displayed in AOO Writer match the display in MS Word 2007
