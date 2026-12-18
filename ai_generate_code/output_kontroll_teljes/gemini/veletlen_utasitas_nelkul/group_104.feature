# Csoport: 104
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Spreadsheet Subtotals Function Max
Scenario: Verify Max subtotal calculation
Given I have launched the application
And I created a new spreadsheet document
And I inserted the following data:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |
When I select the cell range for subtotals
And I click Data then Subtotals
Then the Subtotal dialog appears showing the 1st Group tab
And the Group by combo box defaults to the first column label
When I select a grouping column
And I select the column labels to subtotal
And I select the function Max
And I click the OK button
Then the subtotal result is displayed in hierarchy
When I click the cell containing the result
Then the formula bar shows =SUBTOTAL(4,...)

Feature: Text Input Field Read-Only Mode
Scenario: Edit input fields in read-only mode
Given I have opened AOO
When I create a new field via Create then Field then Others using the Functions tab
And I select Input field type and insert it with a help tip
And I save the document as an odt file
And I change the file property to read-only
And I open the document in read-only mode
Then I am able to edit the input fields
And the field shadings for Input Fields are visible

Feature: Spreadsheet Regular Expression MATCH
Scenario: Validate meta characters in MATCH formulas
Given I have launched the application
When I open the ods sample file
Then formulas with wildcards like *, ?, ^, $, +, ., \, (, {, |, ), } work correctly
When I save the sample file as an Excel file
Then the operation is not supported

Feature: Multiple Subtotal Ranges
Scenario: Perform subtotals on multiple ranges in a spreadsheet
Given I have launched the application
And I created a new spreadsheet document
And I inserted multiple ranges of data
When I select a cell range
And I click Data then Subtotals
Then the subtotal result is displayed in hierarchy
When I select another cell range
And I repeat the subtotal process
Then the subtotal result is displayed in hierarchy
And the layered bar is shown correctly on the left side

Feature: Table Background Graphic
Scenario: Set and verify table background graphics
Given I have opened AOO
When I create a new writer document
And I insert a table and set a background graphic at position left bottom
And I repeat the process 10 times with different positions: left middle, left top, middle middle, middle top, middle bottom, right top, right middle, right bottom, area, and title
And I save the document to odt
And I close and reopen the application
Then the 11 tables have the correct background graphic settings
And I close AOO
