# Csoport: 197
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
# Teszt: AOOTest-1813_Text_background_color.html

Feature: Data Subtotals Average Functionality

Scenario: Verify subtotal average calculation
Given I have launched the application
And I create a new spreadsheet document
And I insert data for Subtotals
| Level | Code | No. | Team Name |
| BS | 20 | 4 | B Elle |
| BS | 20 | 6 | C Sweet |
| BS | 20 | 2 | A Chcomic |
| CS | 30 | 5 | A Ally |
| MS | 10 | 1 | A Joker |
| MS | 10 | 3 | B Kevin |
When I select the cell range for subtotals
And I click Data Subtotals
Then the Subtotal dialog appears with the first column label as the default Group by value
When I select a column label in the Group by combo box
And I select a check box in the Calculate subtotals for box
And I select the Average function in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy
When I click the cell containing the subtotal result
Then the formula bar shows =SUBTOTAL(1,...)

Feature: Multiple Sort Options Persistence

Scenario: Verify multiple sort parameters and undo redo functionality
Given I have launched the application
And I create a spreadsheet document
And I input data into the document
When I set focus in the data range and click Data Sort
Then the Sort dialog pops up
When I select an item in Sort by and choose Ascending
Then the data is sorted accordingly
When I perform Undo and Redo several times
Then the actions work correctly
When I input another data set into the same sheet
And I set focus in the second data range and click Data Sort
Then the Sort dialog pops up
When I select an item in Sort by and choose Ascending
Then the data is sorted accordingly
When I perform Undo and Redo several times
Then the actions work correctly
When I open the Sort dialog
Then the latter created sort parameter overwrites the prior sort parameter
When I save and close the document
And I reopen the document
Then the sort result and parameters are preserved

Feature: OOXML Text Background Color Support

Scenario: Verify text background color consistency with MS Word
Given I have an Apache OpenOffice account
And I download sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from the SVN repository
When I open the document in MS Word 2007
And I open the same document in AOO Writer
Then the document opens successfully
And the character styles display identically in AOO Writer as they do in MS Word 2007
