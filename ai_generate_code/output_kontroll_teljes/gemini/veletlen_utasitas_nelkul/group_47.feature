# Csoport: 47
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Sort Criteria Sort first by

Scenario: Sort data by different criteria
Given I launch the application and create a document
And I input some data
When I click Data then Sort in the main menu
Then the Sort dialog pops up
When I select an item in Sort by list and choose Ascending and click OK
Then the data is sorted by the selected item ascending
When I undo and redo for several times
Then the actions work correctly
When I save and close the document
And I re-open the document and select the data and click Data then Sort
And I change another item in Sort by list and choose Descending in the Sort dialog
And I click OK
Then the data is sorted by the selected item descending

Feature: AutoText Save autotext as DOC

Scenario: Save autotext as a document
Given I create a Text Document
When I select menu Edit then Auto Text or press Ctrl+F3
Then the Auto Text dialog pops up
When I select an Autotext Entry and click Auto Text then Edit
Then a new document with Auto text is created in the main window
When I edit auto text by inserting shape graphic or ole
Then the Save as dialog pops up
When I input name and select doc type and click OK
And I reopen the file
Then the file is saved successfully

Feature: User Variable Input Field Traveling between Input Fields

Background:
Given Open AOO

Scenario: Navigate between input fields using keyboard
Given I start AOO Writer
Then it starts successfully
When I create a new field by Create then Field then Others
Then the reference is inserted in Frame successfully
When I insert two variable input fields
Then the complete content of the Input Field is selected when traveling
When I use the CTRL-TAB-Key
Then a TAB character is inserted inside an Input Field
