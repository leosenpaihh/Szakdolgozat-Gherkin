# Csoport: 146
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html

Feature: Spreadsheet and Text Document Operations

Background:
Given the application is launched

Scenario: Calculate subtotals with Product function
Given a new spreadsheet document is created
And the following data is inserted:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |
When I select the data range
And I select Data then Subtotals
And I set the Group by column
And I select the columns to calculate
And I select the function Product
And I click OK
Then the subtotal result is displayed in hierarchy
And the formula =SUBTOTAL(6,...) is shown in the formula bar

Scenario Outline: Drag and move data with formatting
Given a new spreadsheet document is created
And I input data into cells
And I apply formatting to the data
When I drag and move <selection> to another position
Then the selected <selection> is moved correctly with format
When I perform Undo
Then the move operation is undone
When I perform Redo
Then the move operation is redone

Examples:
| selection |
| a row/column |
| several rows/columns |

Scenario: Insert and update Table of Contents background color
Given a new text document is created
And I input 3 paragraphs with styles Heading 1, Heading 2, and Heading 3
When I select Insert then Indexes and Tables then Indexes and Tables
And I select the Background tab and a color
Then the TOC is inserted
When I edit the TOC
And I select the Background tab and a different color
Then the TOC background color is updated

Scenario: Fold and unfold subtotal results using layered buttons
Given a new spreadsheet document is created
And I insert data for Subtotals
And I select the data range
And I select Data then Subtotals
And I select the Group by column and Sum function
And I click OK
Then the subtotal result is displayed in hierarchy
When I click the - button
Then the data range folds
When I click the + button
Then the data range unfolds
When I click the 1 button
Then only column labels and Grand Total are shown
When I click the 3 button
Then all data and results are shown
When I click the 2 button
Then only column labels and subtotal results are shown

Scenario: Apply bullets from menu
Given a new text document is created
And I input some paragraphs
When I select Format then Bullets and Numbering then Bullets tab
Then the Bullets style is applied to the paragraph
When I select a different Bullets style
Then the new Bullets style is applied
When I select multiple paragraphs and apply Bullets
Then the Bullets style is applied to those paragraphs
When I apply different Bullets to other paragraphs
Then the Bullets styles are applied correctly
