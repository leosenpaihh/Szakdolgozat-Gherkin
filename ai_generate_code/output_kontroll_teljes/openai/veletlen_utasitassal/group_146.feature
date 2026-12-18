# Csoport: 146
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-258_Drag_and_move_data_from_row_column_header_bar_-_format_not_lost.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html

Feature: Data Subtotals and Formatting

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario Outline: Calculate subtotals
    Given I insert data for subtotals
    When I select the cell range <cell_range>
    And I click 'Data' and then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And I select <group_by> in the 'Group by' combo box
    And I select a check box of <calculate_subtotals_for>
    And I select 'Product' in the 'Use function' box
    And I click 'OK'
    Then the subtotal result is displayed according to the group option specified
    And I check the formula in the formula bar

    Examples:
      | cell_range            | group_by | calculate_subtotals_for |
      | the specified range   | Level Code| Team Name               |

  Scenario: Drag and move data
    Given the application is launched
    And a spreadsheet document is created
    When I input data into cells
    And I apply format to the data
    Then all formats work correctly
    When I drag and move a row with the format
    Then the selected row is moved to the position correctly
    When I press Ctrl+Z
    Then the move is undone successfully
    When I press Ctrl+Y
    Then the move is redone successfully
    When I drag and move several rows with the format
    Then the selected rows are moved to the position correctly
    When I press Ctrl+Z
    Then the move is undone successfully
    When I press Ctrl+Y
    Then the move is redone successfully

  Scenario: Insert TOC with background color
    Given I create a new Text Document
    And I input 3 paragraphs applying Heading 1-3 style
    When I select menu 'Insert' and then 'Indexes and Tables' and then 'Background tab'
    Then the Indexes and Tables dialog pops up
    When I select a color and click OK
    Then the TOC is inserted
    When I edit the TOC and select another color
    Then the changes are successful

  Scenario Outline: Subtotals Layered buttons
    Given I insert data for subtotals
    When I select the cell range <cell_range>
    And I click 'Data' and then 'Subtotals'
    Then the 'Subtotals' dialog appears
    And I select <group_by> in the 'Group by' combo box
    And I select a check box of <calculate_subtotals_for>
    And I select 'Sum' in the 'Use function' box
    And I click 'OK'
    Then the subtotal result is displayed according to the group option specified
    When I click the '-' button to fold the data range
    Then it folds successfully
    When I click the '+' button to unfold the data range
    Then it unfolds successfully
    When I click the '1' button on the top of the left side bar
    Then all layers will be folded
    When I click the '3' button on the top of the left side bar
    Then all layers will be unfolded
    When I click the '2' button on the top of the left side bar
    Then only the labels and subtotal results are shown

    Examples:
      | cell_range             | group_by         | calculate_subtotals_for |
      | the specified range    | Column Label     | Numbers                 |

  Scenario: Apply Bullets from menu
    Given I create a new Text Document
    And I input some paragraphs
    When I move the cursor in one paragraph and select menu 'Format' and 'Bullets and Numbering' and then 'Bullets tab'
    Then the Bullets style is applied to the paragraph
    When I reopen the Bullets and Numbering dialog and select another style and click OK
    Then the new Bullets style is applied to the paragraph
    When I select multiple paragraphs and apply Bullets
    Then the Bullets style is applied to the paragraphs
    When I apply different Bullets to other paragraphs
    Then the Bullets styles are applied to the paragraphs
