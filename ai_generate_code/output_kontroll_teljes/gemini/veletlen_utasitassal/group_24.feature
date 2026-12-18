# Csoport: 24
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html

Feature: AOO Functionality Verification

Scenario: Verify Contrasting Color Basic Emphasis Animation Effect support
Given I have access to the MS PowerPoint sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx
When I open the document in AOO
Then the document should open successfully
And the animation should display identically in AOO Impress as it does in MS PowerPoint

Scenario: Verify Data Subtotals without sorting
Given I have a new spreadsheet document with data
When I select the data range
And I open Data Subtotals
And I configure the grouping and sum function
And I switch to the Options tab
And I uncheck pre-sort area according to groups
And I click OK
Then the data should be grouped without being sorted

Scenario: Insert Index of Tables
Given I have a new text document
When I insert multiple tables with captions
And I open the Indexes and Tables dialog
And I set the type to Index of Tables
And I select References from Display
And I confirm the dialog
Then the Index of Tables should be inserted successfully

Scenario: Copy table row to a smaller table
Given I have a new text document with a table containing data
When I select and copy a row
And I paste it into a table with fewer columns
Then the data should be pasted until the column limit
And the remaining data should be truncated
And Undo and Redo operations should function correctly

Scenario: Apply Numbering from menu
Given I have a new text document with paragraphs
When I select a paragraph
And I apply a numbering style via Format Bullets and Numbering
Then the numbering style should be applied to the paragraph
When I select multiple paragraphs
And I apply a different numbering style
Then all selected paragraphs should reflect the new numbering style

Scenario Outline: Verify Data Validity Criteria for Time
Given I have a new spreadsheet with a cell range set to Data Validity Criteria Time
And I have configured an error alert message for invalid values
When I input <input_value> into the range
Then I should <result_expectation>
Examples:
| input_value | result_expectation |
| 27:00 | see no message dialog |
| 21:00 | see no message dialog |
| 1.125 | see no message dialog |
| 0.875 | see no message dialog |
| 03:00:01 | see a stop message dialog |
| 20:59:59 | see a stop message dialog |
| 1.126 | see a stop message dialog |
| 0.874 | see a stop message dialog |
| letters | see a stop message dialog |
| 24:00 | see no message dialog |
| 12:00 | see a stop message dialog |
