# Csoport: 146
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html

Feature: Spreadsheet and Document Functionality Testing

Background:
Given the application is launched
And a new document is created

Scenario: AOOTest-361 Data Subtotals Function Product
Given the spreadsheet contains data with headers Level, Code, No., Team, Name
And the rows are:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |
When I select the cell range
And I click "Data" then "Subtotals"
Then the "Subtotal" dialog appears with "1st Group" tab
When I select a column label to group by
And I select the column labels to calculate subtotals for
And I select the function "Product" in the "Use function" box
And I click "OK"
Then the subtotal result is displayed in hierarchy
When I click the cell containing the subtotal result
Then the formula bar shows "=SUBTOTAL(6,...)"

Scenario: AOOTest-258 Drag and move data from row column header bar
Given I input data into cells
And I apply format to the data
When I drag and move a row/column with the format to another position
Then the selected row/column is moved to the position correctly
When I press Ctrl+Z
Then the move operation is undone
When I press Ctrl+Y
Then the move operation is redone
When I drag and move several rows/columns with the format to another position
Then the selected rows/columns are moved to the position correctly
When I press Ctrl+Z
Then the multiple rows/columns move is undone
When I press Ctrl+Y
Then the multiple rows/columns move is redone

Scenario: AOOTest-660 TOC Background Color
Given I input 3 paragraphs in a text document
And I apply Heading 1-3 style to each paragraph
When I select menu "Insert" then "Indexes and Tables" then "Indexes and Tables" then "Background tab"
Then the "Indexes and Tables" dialog pops up
When I select a color and click "OK"
Then the TOC is inserted
When I edit the TOC and select the "Background" tab and select another color and click "OK"
Then the background color is updated successfully

Scenario: AOOTest-366 Data Subtotals Layered buttons
Given I insert data for Subtotals in a spreadsheet
When I select the cell range
And I click "Data" then "Subtotals"
And I select the group column, calculate columns, and select "Sum" function
And I click "OK"
Then the subtotal result is displayed in hierarchy
When I click the "-" button
Then the data range is folded
When I click the "+" button
Then the data range is unfolded
When I click the "1" button on the left side bar
Then all layers are folded showing only labels and Grand Total
When I click the "3" button
Then all layers are unfolded showing all data
When I click the "2" button
Then data layers are unfolded showing labels and subtotal results

Scenario: AOOTest-673 Apply Bullets from menu
Given I have a text document with some paragraphs
When I place the cursor in a paragraph
And I select menu "Format" then "Bullets and Numbering" then "Bullets tab"
Then the Bullets style is applied to the paragraph
When I reopen the "Bullets and Numbering" dialog and select another style and click "OK"
Then the new Bullets style is applied
When I select multiple paragraphs and apply Bullets
Then the Bullets style is applied to the paragraphs
When I apply different Bullets to other paragraphs
Then the respective Bullets styles are applied
