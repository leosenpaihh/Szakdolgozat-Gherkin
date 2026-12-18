# Csoport: 146
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html

Feature: Data Subtotals and Related Functions

  Scenario: Calculate subtotals using the Product function
    Given Launch Application
    And Create a new spreadsheet document
    And Insert data for Subtotals
    | Level | Code | No | Team Name |
    | BS    | 20   | 4  | B Elle    |
    | BS    | 20   | 6  | C Sweet   |
    | BS    | 20   | 2  | A Chcomic |
    | CS    | 30   | 5  | A Ally    |
    | MS    | 10   | 1  | A Joker   |
    | MS    | 10   | 3  | B Kevin   |
    When I select the cell range to calculate subtotals
    And I click 'Data' -> 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    When I select a label of a column in the 'Group by' combo box
    And I select the check box of the column labels to subtotal
    And I select the function 'Product' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When I click the cell that contains the result of subtotal
    Then a formula =SUBTOTAL(6,...) is shown in formula bar

  Scenario: Drag and move data within an SC document
    Given Launch application
    And Create a sc document
    When I input data into cells
    And I apply format to the data
    Then verify all format works correctly
    When I drag and move a row/column with the format to another position
    Then verify the selected row/column is moved correctly
    When I press Ctrl+Z
    Then 'move row/column' is undone successfully
    When I press Ctrl+Y
    Then 'move row/column' is redone successfully
    When I drag and move several rows/columns with the format to another position
    Then verify the selected rows/columns are moved correctly
    When I press Ctrl+Z
    Then 'move rows/columns' is undone successfully
    When I press Ctrl+Y
    Then 'move rows/columns' is redone successfully

  Scenario: Insert and edit Table of Contents with background color
    Given New a Text Document
    And Input 3 paragraphs and apply Heading 1-3 style
    When I select menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
    Then Indexes and Tables dialog pops up
    When I select a color and click OK
    Then TOC is inserted
    When I edit the TOC, select Background tab and choose another color then click OK
    Then it is changed successfully

  Scenario: Utilize layered buttons for subtotal results
    Given Launch Application
    And Create a new spreadsheet document
    And Insert data for Subtotals
    When I select the cell range to calculate subtotals
    And I click 'Data' -> 'Subtotals'
    Then the 'Subtotals' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    When I select a column label in 'Group by' combo box
    And I select a check box of the column labels to subtotal
    And I select the function 'Sum' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When I click the '-' button to fold the data range
    Then it works successfully
    When I click the '+' button to unfold the data range
    Then it works successfully
    When I click the '1' button on the left side bar
    Then all layers will be folded
    When I click the '3' button on the left side bar
    Then all layers will be unfolded
    When I click the '2' button on the left side bar
    Then only the labels of column and the subtotal results are shown

  Scenario: Apply bullets from the menu
    Given New a Text Document
    And Input some paragraphs
    When I move cursor in one paragraph and select menu Format -> Bullets and Numbering -> Bullets tab
    Then the Bullets style is applied to the paragraph
    When I reopen Bullets and Numbering dialog, select another style and click OK
    Then the new Bullets style is applied to the paragraph
    When I select multiple paragraphs and apply Bullets
    Then the Bullets style is applied to the paragraphs
    When I apply different Bullets to other paragraphs
    Then the Bullets styles are applied to the paragraphs
