# Csoport: 63
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html

Feature: Sort Criteria Sort functionality

Scenario: Sort data with multiple criteria
Given I have launched the application
And I have created a spreadsheet document with data
When I navigate to Data then Sort in the main menu
And I select an item in Sort by list and choose Ascending and click OK
Then the data is sorted by the selected item ascending
When I perform Undo and Redo operations
Then the operations work correctly
And I save and close the document
When I re-open the document and select the data and click Data then Sort
And I change an item in Then by list and choose Descending and click OK
Then the data is sorted by the first item ascending and the second item descending
When I click Data then Sort
Then the data is sorted by the first item ascending and the second item descending and the third item descending
And I perform Undo and Redo operations
Then the operations work correctly
And I save and close the document
When I reopen the document
Then the data sort is not lost

Feature: PowerPoint Animation support

Scenario: Verify Fly In From Top Entrance Animation Effect in AOO
Given a sample document FFCMS2007FFCSD_Animation_Fly0040.pptx exists
When I open the document in AOO
Then it is opened successfully
When I play the animation by main menu or F5
Then it displays the same effect as seen in MS PowerPoint 2007
