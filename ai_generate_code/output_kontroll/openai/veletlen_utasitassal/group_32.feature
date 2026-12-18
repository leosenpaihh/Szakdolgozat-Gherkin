# Csoport: 32
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html

Feature: Chart and Document Operations

  Background: 
    Given I launch the application and create a document with the following data:
      | Item         | Units | Counts | Total   |
      | Binders      | 3.00  | 38     | 114.00  |
      | Desk         | 5.00  | 47     | 235.00  |
      | PEN          | 8.00  | 34     | 272.00  |
      | Pen Sets     | 12.00 | 15     | 180.00  |
      | Pencils      | 1.00  | 55     | 55.00   |

  Scenario Outline: Create and verify chart type
    When I select a range from the data and click "Create Chart"
    And I click the "Finish" button
    Then a chart is created on the selected range
    When I double-click the chart to enter edit mode
    Then I click "Layout" and "Chart Type"
    And I check "<Chart Type>" in the left panel
    Then the selected type is displayed in the right panel
    When I select "<Type>" from the type list
    Then the chart changes to the selected type
    When I click "OK"
    And I save and close the document and re-open it
    Then the chart setting is not lost

    Examples:
      | Chart Type | Type      |
      | Stock      | Stock     |

  Scenario: Check OOXML support with alignment feature
    Given I need an apache.org account to get a sample document
    When I open the sample document "MS2007FFCSC_CellStyle_Alignment.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check that the alignment attributes display the same visually in both MS Excel and AOO Calc

  Scenario: Create and verify subtotals with page breaks
    Given I create a spreadsheet document
    When I input data into a range of cells from row 1048560 to 1048570 with the first row as column labels
    And I select the area to calculate subtotals for
    And I click "Data" and "Subtotals"
    And I select a column in the "Group By" box
    And I select check boxes for value columns in the "Calculate subtotals for" box
    And I select a function in the "Use function" box
    And I select "Page break between groups" in the "Option" tab
    And I click "OK"
    Then the subtotal results are displayed hierarchically with a blue page break line inserted after each group of subtotaled data

  Scenario: Copy row to another table
    Given I create a new text document
    And I create a table, input data in cells, and format the table
    When I select row(s) and copy
    And I insert another table with fewer columns and select a cell to paste
    Then the data is pasted with data beyond the second column lost and the table does not add columns for them
    When I perform undo/redo
    Then it is successful
