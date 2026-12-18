# Csoport: 195
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: Sort Options Copy sort results to

Scenario: Verify sort functionality and persistence
Given the application is launched
And a spreadsheet document is created
When some data is input
Then the sort dialog pops up
When an item is selected in the Sort by list with Ascending order
Then the data is sorted by the selected item ascending and case sensitively
When Undo and Redo are performed several times
Then the operations work correctly
When focus is moved to another sheet and a cell range is selected
Then a named range is created
When focus is set to the original data
And an item is selected in the Sort by list with Ascending order
Then the data is sorted by the selected item ascending and case sensitively
When Undo and Redo are performed several times
Then the operations work correctly
When the document is saved and closed
And the document is reopened
Then the data sort is preserved

Feature: PureText Bold and Italic support in MS PowerPoint

Scenario: Verify Grow with Color Basic Emphasis Animation Effect
Given the sample document FFCMS2007FFCSD_Animation_55.pptx is opened in MS PowerPoint 2007
And the animation effect is verified by playing it
When the document is opened in AOO
Then it is opened successfully
When the presentation is played in AOO Impress
Then the animation displays the same as in MS PowerPoint
