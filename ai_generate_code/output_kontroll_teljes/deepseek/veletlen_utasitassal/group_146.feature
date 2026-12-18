# Csoport: 146
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html

Feature: Data Subtotals Function Product
  Scenario: Calculate subtotals using Product function
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for subtotals with columns Level, Code, No., Team Name
    When the cell range for subtotals is selected
    And 'Data -> Subtotals' is clicked
    Then the 'Subtotal' dialog appears with '1st Group' tab and 'Group by' defaulting to first column label
    When the 'Group by' column label is selected
    And the check box for column labels to subtotal is selected in 'Calculate subtotals for'
    And 'Product' is selected in 'Use function'
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then a formula =SUBTOTAL(6,...) is shown in the formula bar

Feature: Drag and Move Data from Row Column Header Bar Format Not Lost
  Scenario: Drag and move single row/column with format preserved
    Given the application is launched and a spreadsheet document is created
    And data is input into cells
    And format is applied to the data
    When a row/column with format is dragged and moved to another position
    Then the selected row/column is moved to the position correctly
    When Ctrl+Z or 'Edit -> Undo' is pressed
    Then the move row/column is undone successfully
    When Ctrl+Y or 'Edit -> Redo' is pressed
    Then the move row/column is redone successfully

  Scenario: Drag and move multiple rows/columns with format preserved
    Given the application is launched and a spreadsheet document is created
    And data is input into cells
    And format is applied to the data
    When several rows/columns with format are dragged and moved to another position
    Then the selected rows/columns are moved to the position correctly
    When Ctrl+Z or 'Edit -> Undo' is pressed
    Then the move rows/columns is undone successfully
    When Ctrl+Y or 'Edit -> Redo' is pressed
    Then the move rows/columns is redone successfully

Feature: TOC Background Color
  Scenario: Set and change TOC background color
    Given a new text document is created with 3 paragraphs having Heading 1-3 styles applied
    When 'Insert -> Indexes and Tables -> Indexes and Tables -> Background tab' is selected
    Then the Indexes and Tables dialog pops up
    When a color is selected and OK is clicked
    Then the TOC is inserted
    When the TOC is edited, the Background tab is selected, another color is chosen, and OK is clicked
    Then the background color change succeeds

Feature: Data Subtotals Layered Buttons on Left Side Bar
  Scenario: Use layered buttons to fold and unfold subtotal results
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for subtotals
    When the cell range for subtotals is selected
    And 'Data -> Subtotals' is clicked
    Then the 'Subtotals' dialog appears with '1st Group' tab and 'Group by' defaulting to first column label
    When a column label is selected in 'Group by'
    And the check box for column labels containing numbers is selected in 'Calculate subtotals for'
    And 'Sum' is selected in 'Use function'
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the '-' button is clicked
    Then the data range folds successfully
    When the '+' button is clicked
    Then the data range unfolds successfully
    When the '1' button on the top of the left side bar is clicked
    Then all layers are folded and only column labels and Grand Total are shown
    When the '3' button on the top of the left side bar is clicked
    Then all layers are unfolded and all data and results are shown
    When the '2' button on the top of the left side bar is clicked
    Then all data layers are unfolded and only column labels and subtotal results are shown

Feature: Apply Bullets from Menu
  Scenario: Apply and change bullets from menu
    Given a new text document is created
    And some paragraphs are input
    When the cursor is placed in one paragraph and 'Format -> Bullets and Numbering -> Bullets tab' is selected
    Then the Bullets style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened, another style is selected, and OK is clicked
    Then the new Bullets style is applied to the paragraph
    When multiple paragraphs are selected and Bullets is applied
    Then the Bullets style is applied to the paragraphs
    When different Bullets are applied to other paragraphs
    Then the Bullets styles are applied to the paragraphs
