# Csoport: 78
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-631_Chart_Create_3D.html

Feature: Document data sorting and chart creation

Scenario: Sort options range contains column labels
Given I have launched the application and created a spreadsheet document
And I have input data into the spreadsheet
When I navigate to Data then Sort in the main menu
Then the Sort dialog should pop up
When I select an item in the Sort by list and choose Ascending
Then the data should be sorted by the selected item in ascending order
When I perform Undo and Redo operations multiple times
Then the sorting operations should work correctly
When I copy the data into another sheet
And I select the same item in the Sort by list and choose Ascending
Then the data should be sorted by the selected item in ascending order
When I perform Undo and Redo operations multiple times
Then the sorting operations should work correctly
When I save and close the document
And I reopen the document
Then the sort state should be preserved

Scenario Outline: Create 3D charts in Writer
Given I have started a Writer document
When I create a chart with the 3D type <chart_type> using default settings
And I save the document
And I reopen the document
Then the chart should show up with no changes

Examples:
| chart_type |
| 3D |
