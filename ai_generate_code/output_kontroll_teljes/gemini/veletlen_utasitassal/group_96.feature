# Csoport: 96
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: OpenOffice Application Testing

Background:
  Given the application is launched

Scenario: Test context menu can work well when selecting chart data point
  Given a new spreadsheet document is created with data
  And a chart is created with all chart elements enabled
  When I select a chart data point
  And I right click the mouse
  Then a context menu should be displayed
  When I select "Format Data Point"
  Then the Data Point dialog should be displayed
  When I apply settings in the Data Point dialog and click OK
  Then the settings should be applied correctly
  When I select "Create Single Data Label"
  Then a data label should be created for the data point
  When I right click the same data point
  And I select "Format Single Data Label"
  Then the Format Single Data Label dialog should be displayed
  When I make changes and click OK
  Then the settings should be applied correctly
  When I select "Delete Single Data Label"
  Then the data label should be deleted
  When I select "Reset Data Point"
  Then the data point should be reset

Scenario: Check OOXML support for 25% Amount Transparency Basic Emphasis Animation Effect
  Given a sample document "FFCMS2007FFCSD_Animation_Transparency0010.pptx" is opened in MS PowerPoint 2007
  When I play the presentation
  Then I observe the animation effect
  When I open the document in AOO
  Then the document should open successfully
  When I play the presentation in AOO
  Then it should display the same effect as in MS PowerPoint

Scenario: Test Subtotals function with Var(sample)
  Given a new spreadsheet document with data
  When I select the cell range for subtotals
  And I click "Data" then "Subtotals"
  Then the Subtotal dialog appears with "1st Group" tab
  When I group by a column
  And I select a column in "Calculate subtotals for"
  And I select the function "Var(sample)"
  And I click "OK"
  Then the subtotal result is displayed in hierarchy
  When I click the cell containing the result
  Then the formula bar shows "=SUBTOTAL(10,...)"

Scenario Outline: Test Asian Typography page inherits high contrast schema
  Given the system accessibility is set to "<schema>"
  And a new spreadsheet document with data is created
  And a chart is created with a title
  Then the chart icon should inherit "<schema>"
  When I enter chart edit mode
  And I select the title and choose "Format Title"
  And I navigate to the "Asian Typography" page
  Then the page should inherit "<schema>"

  Examples:
  | schema |
  | High Contrast White |
  | High Contrast Black(Extra Large) |

Scenario: Sort Options Custom sort order Predefined in preferences
  Given the custom sort list is defined in Tools-Options-OpenOffice Calc-Sort Lists
  And a new spreadsheet document with data is created
  When I open the Sort dialog
  And I sort by an item in Ascending order
  Then the data should be sorted by the selected item in alphabetical order
  When I perform Undo and Redo multiple times
  Then the operations should work correctly
  When I copy data to another sheet
  And I sort by an item in Ascending order using the custom list
  Then the data should be sorted according to the custom order
  When I save, close, and reopen the document
  Then the data sort order should be preserved
