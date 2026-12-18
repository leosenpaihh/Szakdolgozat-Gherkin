# Csoport: 96
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html

Feature: Chart Context Menu and Data Point Management

  Background:
    Given a new spreadsheet document is created with data
    And a chart is created from the data
    And a chart title, grid, and data series are added

  Scenario: Test context menu works well when selecting chart data point
    Given the chart data point is selected
    When I right-click the mouse
    Then a context menu should pop up
    When I select "Format Data Point"
    Then the Data Point dialog should pop up
    When I make some settings on the Data Point dialog and click OK
    Then the settings should be applied to the selected column correctly
    When I repeat step 3 and step 4
    Then the process should continue without issues
    When I select "Create Single Data Label"
    Then a Data Label should be created for the selected data point
    When I select the data point again and right-click the mouse
    Then a context menu similar to before should pop up
    When I select "Format Single Data Label"
    Then a dialog should pop up
    When I make changes and click OK
    Then the settings should be applied correctly
    When I repeat step 9
    Then the Data Label should remain as expected
    When I select "Delete Single Data Label"
    Then the Data Label should be deleted correctly
    When I repeat step 9
    Then the Data Label should not exist
    When I select "Reset Data Point"
    Then the Data Point should reset correctly

Feature: OOXML Support for Animation Effects

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Check OOXML support with 25% Amount Transparency Basic Emphasis Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx in MS PowerPoint 2007
    When I play the presentation by main menu or press F5
    Then I should see the animation effect
    Given I open the same document in AOO
    Then it should open successfully
    When I play it by main menu or press F5
    Then it should display the same animation as in MS PowerPoint

Feature: Data Subtotals Function

  Scenario: Test Data Subtotals with Var(sample)
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for subtotals
    When I select the cell range for subtotals
    Then the contents in the first row should be regarded as column labels
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog should appear
    And the current tab page should be '1st Group'
    When I select a label in the 'Group by' combo box
    And I select checkboxes for the column labels I want to subtotal
    And I select 'Var(sample)' in the 'Use function' box
    When I click 'OK'
    Then the subtotal result should be displayed in hierarchy
    When I click the cell containing the result of subtotal
    Then a formula =SUBTOTAL(10,...) should be shown in the formula bar

Feature: Asian Typography High Contrast Schema

  Background:
    Given I go to Control Panel and select Accessibility Options
    And on the Display tab, I check the option 'Use High Contrast'
    And I select the high contrast scheme 'High Contrast White'

  Scenario: Test Asian Typography page inherit high contrast schema
    Given I create some data in a new spreadsheet document
    When I create a chart and insert a title
    Then I should check if the Bubble chart icon inherits 'High Contrast White'
    When I double click the chart to enter edit mode
    And I select the title and choose format title
    And I go to the Asian Typography page
    Then I should check if it inherits 'High Contrast White'
    When I repeat the steps to check 'High Contrast Black(Extra Large)'
    Then the high contrast scheme should be inherited 

Feature: Custom Sort Order in Preferences

  Scenario: Test custom sort order in OpenOffice Calc
    Given I click Tools - Options - OpenOffice Calc - Sort Lists
    When I click the New button
    And I input custom order 'red yellow blue green white black'
    And I click the Add button
    And I click OK to close Options
    Given I launch the application and create a new spreadsheet document
    When I input some data
    Then the sort dialog should pop up
    When I select an item in 'Sort first by' list and choose 'Ascending'
    Then the data should be sorted in ascending order
    When I undo and redo several times
    Then it should work correctly
    When I copy the original data to another sheet
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then the data should be sorted in custom order
    When I undo and redo several times
    Then it should work correctly
    When I save and close the document
    And I reopen the document
    Then the data sort should not be lost
