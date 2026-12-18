# Csoport: 96
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Chart Context Menu Functionality
  Scenario: Test context menu can work well when select chart data point
    Given a new spreadsheet document
    And input some data and create a chart
    And add chart title, grid, and data series
    When I select a chart data point
    And right click the mouse
    Then a context menu should be displayed
    When I select Format Data Point
    Then the Data Point dialog is displayed
    When I make settings on the Data Point dialog and click OK
    Then the settings should be applied to the column
    When I select Create Single Data Label
    Then a data label is created for the selected data point
    When I select the data point again and right click
    Then the context menu should be displayed
    When I select Format Single Data Label
    Then the format dialog is displayed
    When I make changes and click OK
    Then the settings should be applied correctly
    When I select Delete Single Data Label
    Then the data label is deleted
    When I select Reset Data Point
    Then the data point is reset correctly

Feature: OOXML PowerPoint Animation Support
  Scenario: Check OOXML MS PowerPoint support with 25% Amount Transparency Basic Emphasis Animation Effect
    Given a sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx
    When I open the document in AOO
    Then the document should open successfully
    When I play the presentation
    Then the animation effect should display the same as in MS PowerPoint

Feature: Spreadsheet Subtotals Function
  Scenario: Test Subtotals Var(sample) function
    Given a new spreadsheet document with data
    When I select the cell range
    And I click Data then Subtotals
    Then the Subtotal dialog appears
    When I group by the first column
    And I select the columns to subtotal
    And I select the function Var(sample)
    And I click OK
    Then the subtotal result is displayed in hierarchy
    When I click the cell containing the result
    Then the formula =SUBTOTAL(10,...) should be shown in the formula bar

Feature: Windows Chart Asian Typography High Contrast Inheritance
  Scenario Outline: Test Asian Typography page inherits high contrast schema
    Given the system high contrast scheme is set to <scheme>
    And a new spreadsheet document with a chart
    When I double click the chart to enter edit mode
    And I select the title and open the Format Title dialog
    And I navigate to the Asian Typography page
    Then the page should inherit the <scheme>

    Examples:
      | scheme |
      | High Contrast White |
      | High Contrast Black(Extra Large) |

Feature: Sort Options Custom Sort Order
  Scenario: Test custom sort order in preferences
    Given a custom sort list is defined in preferences
    And a spreadsheet document with input data
    When I select a column to sort
    And I choose Ascending order
    Then the data should be sorted by the custom order
    When I perform multiple Undo and Redo operations
    Then the document state should remain correct
    When I save and close the document
    And I reopen the document
    Then the data sort should be preserved
