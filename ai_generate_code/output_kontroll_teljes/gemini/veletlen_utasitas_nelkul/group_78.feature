# Csoport: 78
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-631_Chart_Create_3D.html

Feature: Sort Options Range contains column labels

Scenario: Sort data with column labels and verify undo/redo functionality
Given I have launched the application and created a spreadsheet document
And I have input data into the spreadsheet
When I select Data from the main menu and click Sort
And I select an item in the Sort by list and choose Ascending
Then the data should be sorted by the selected item in ascending order
When I perform Undo and Redo multiple times
Then the operations should work correctly
When I copy the same data into another sheet
And I select the same item in the Sort by list and choose Ascending
Then the data should be sorted by the selected item in ascending order
When I perform Undo and Redo multiple times
Then the operations should work correctly
When I save and close the document
And I reopen the document
Then the sort configuration should be preserved

Feature: Create 3D Chart in Writer

Scenario: Create and save all 3D type charts in Writer
Given I have started a Writer document
When I create all 3D type charts in Writer using default settings
And I save the document and open it again
Then the charts should show up with no changes
