# Csoport: 32
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html

Feature: Chart Type Adjustment and Data Handling in AOO

  Background:
    Given I have launched the application and created a spreadsheet document
    And I have input data into the document

  Scenario: Adjust chart type to Stock
    When I select a range from the data and click Create-Chart
    And I click the Finish button
    Then a chart is created on the selected range
    When I double-click the chart to enter chart edit mode
    Then I click Layout-Chart Type
    And the Chart Type dialog pops up
    When I check 'Stock' in the left panel
    Then Stock type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected stock type
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

  Scenario: Check OOXML support with alignment
    Given I have access to apache.org account
    When I open the sample document from the specified URL in MS Excel 2007
    Then the document can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the alignment attributes in both steps
    Then the display in step 2 is the same as the display in step 1

  Scenario: Create subtotals in spreadsheet
    When I input data into a range of cells from row 1048560 to 1048570
    And I select the area in the sheet to calculate subtotals for
    When I click Data-Subtotals
    Then the 'Subtotals' dialog appears
    When I select the column in the 'Group By' box
    And I select the checkboxes for the columns containing values for subtotal
    And I select the function to calculate the subtotals in the 'Use function' box
    And I click the 'Option' tab page and check 'Page break between groups'
    When I click 'OK'
    Then the subtotal result is displayed in hierarchy according to group options
    And a blue page break line is inserted after each group of subtotaled data

  Scenario: Copy row to another table
    When I create a new Text Document
    And I create a table, input some data in cells, and format the table
    And I select row(s) and copy
    And I insert another table with fewer columns than the first
    And I select a cell and paste
    Then the data is pasted from the cell, and the data beyond the second column are lost
    And the table does not add columns for the lost data
    When I perform Undo/Redo
    Then it is successful
