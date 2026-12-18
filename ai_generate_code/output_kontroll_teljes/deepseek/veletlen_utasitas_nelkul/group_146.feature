# Csoport: 146
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html

Feature: Data Subtotals Function Product
  Scenario: AOOTest-361 Data Subtotals Function Product
    Given Launch Application
    And Create a new spreadsheet document
    And Insert some data for Subtotals with columns Level Code No. Team Name and rows BS 20 4 B Elle, BS 20 6 C Sweet, BS 20 2 A Chcomic, CS 30 5 A Ally, MS 10 1 A Joker, MS 10 3 B Kevin
    When Select the cell range that you want to calculate subtotals for
    And Click 'Data->Subtotals'
    Then The 'Subtotal' dialog appears with '1st Group' tab and 'Group by' defaulting to the first column label
    When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data
    And In the 'Calculate subtotals for' box select a check box of the column labels that you want to subtotal
    And In the 'Use function' box select the function 'Product'
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(6,...) shown in formula bar

Feature: Drag and Move Data from Row Column Header Bar Format Not Lost
  Scenario: AOOTest-258 Drag and move data from row column header bar format not lost
    Given Launch application and create a sc document
    And Input data into cells
    And Apply format to the data
    Then Verify all format works correctly
    When Drag and move a row/column with the format to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or Click 'Edit->Undo'
    Then Undo 'move row/column' successfully
    When Press Ctrl+Y or Click 'Edit->Redo'
    Then Redo 'move row/column' successfully
    When Drag and move several rows/columns with the format to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or Click 'Edit->Undo'
    Then Undo 'move rows/columns' successfully
    When Press Ctrl+Y or Click 'Edit->Redo'
    Then Redo 'move rows/columns' successfully

Feature: TOC Background Color
  Scenario: AOOTest-660 TOC Background Color
    Given New a Text Document and input 3 paragraphs apply Heading 1-3 style to them for each paragraph
    When Select menu Insert->Indexes and Tables->Indexes and Tables->Background tab
    Then Indexes and Tables dialog pops up
    When Select a color and click OK
    Then TOC is inserted
    When Edit the TOC select Background tab select other color and click OK
    Then Successfully

Feature: Data Subtotals Layered Buttons on Left Side Bar for Subtotal Results
  Scenario: AOOTest-366 Data Subtotals Layered buttons on left side bar for subtotal results
    Given Launch Application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range that you want to calculate subtotals for
    And Click 'Data->Subtotals'
    Then The 'Subtotals' dialog appears with '1st Group' tab and 'Group by' defaulting to the first column label
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box select a check box of the column labels which contains numbers that you want to subtotal
    And In the 'Use function' box select the function 'Sum'
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the '-' button to fold the data range
    Then It works successfully
    When Click the '+' button to unfold the data range
    Then It works successfully
    When Click the '1' button on the top of the left side bar
    Then All layers will be folded and only the labels of column and the Grand Total are shown
    When Click the '3' button on the top of the left side bar
    Then All layers will be unfolded and all data and results are shown
    When Click the '2' button on the top of the left side bar
    Then All data layers will be unfolded and only the labels of column and the subtotal results are shown

Feature: Apply Bullets from Menu
  Scenario: AOOTest-673 Apply Bullets from menu
    Given New a Text Document
    And Input some paragraphs
    When Move cursor in one paragraph and select menu Format->Bullets and Numbering->Bullets tab
    Then The Bullets style is applied to the paragraph
    When Reopen Bullets and Numbering dialog select another style and click OK
    Then The new Bullets style is applied to the paragraph
    When Select multi paragraph and apply Bullets
    Then The Bullets style is applied to the paragraphs
    When Apply different Bullets to other paragraphs
    Then The Bullets styles are applied to the paragraphs
