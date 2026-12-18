# Csoport: 96
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Chart Context Menu Data Point
  Scenario: Test context menu can work well when select chart data point
    Given a new spreadsheet document with data and a chart
    And chart title, grid, data series and all chart elements are enabled
    When the chart data point is selected
    Then the chart point is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When Format Data Point is selected
    Then the Data Point dialog is displayed
    When settings are made on the Data Point dialog and OK is clicked
    Then the settings are applied to the selected column correctly
    When the data point is selected again and the mouse is right-clicked
    Then the context menu is displayed with Create Single Data Label
    When Create Single Data Label is selected
    Then a Data Label is created for the selected data point
    When the selected data point is right-clicked again
    Then the context menu is displayed with Format Single Data Label
    When Format Single Data Label is selected
    Then the dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly
    When the data point is right-clicked again
    And Delete Single Data Label is selected
    Then the Data Label is deleted correctly
    When the data point is right-clicked again
    And Reset Data Point is selected
    Then the data point is reset correctly

Feature: Animation Emphasis Basic Amount Transparency Effect
  Scenario: Check OOXML MS PowerPoint support with 25% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx is opened in MS PowerPoint 2007 and played
    Then the animation effect is observed
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Data Subtotals Function Varsample
  Scenario: Test Subtotals with Var(sample) function
    Given a new spreadsheet document with data inserted for Subtotals
    When the cell range to calculate subtotals for is selected
    And Data - Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab page and Group by combo box using the first column label as default
    When a column label containing numbers or characters is selected in the Group by combo box
    And a check box of the column labels to subtotal is selected in the Calculate subtotals for box
    And the function Var(sample) is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the cell containing the subtotal result is clicked
    Then a formula =SUBTOTAL(10,...) is shown in the formula bar

Feature: Windows Chart Asian Typography High Contrast Schema
  Scenario: Test Asian Typography page inherits high contrast schema
    Given the high contrast scheme High Contrast White is selected in Control Panel Accessibility Options
    When a new spreadsheet document is created with data
    And a chart is created using the data and a title is inserted
    Then the Bubble chart icon inherits the High Contrast White scheme
    When the chart is double-clicked to enter edit mode
    And the title is selected and Format Title is selected from the context menu
    And the Asian Typography page is opened
    Then it inherits the High Contrast White scheme
    When the high contrast scheme High Contrast Black(Extra Large) is selected
    And the chart title Asian Typography page is opened again
    Then the High Contrast Black(Extra Large) scheme is inherited

Feature: Sort Options Custom Sort Order Predefined in Preferences New List
  Scenario: Test custom sort order predefined in preferences new list
    Given Tools - Options - OpenOffice Calc - Sort Lists is opened
    When New is clicked
    And a custom order 'red yellow blue green white black' is entered in the Entries field
    And Add is clicked
    And OK is clicked to close Options
    Then the custom sort list is added
    When a new spreadsheet document is created and data is input
    And an item is selected in the Sort first by list with Ascending chosen
    Then the data is sorted by the selected item ascending in alphabet order
    When Undo and Redo are performed several times
    Then it works correctly
    When the original data is copied to another sheet
    And an item is selected in the Sort by list with Ascending chosen
    Then the data is sorted by the selected item ascending in custom order
    When Undo and Redo are performed several times
    Then it works correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost
