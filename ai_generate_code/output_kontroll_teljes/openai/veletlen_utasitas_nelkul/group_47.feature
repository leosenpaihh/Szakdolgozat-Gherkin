# Csoport: 47
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Sorting and AutoText Functionality in AOO

  Background: 
    Given the user has launched the application
  
  Scenario: Sort data by selected criteria in ascending order
    When the user creates a document
    And the user inputs some data
    And the user clicks on Data -> Sort in the main menu
    Then the sort dialog pops up
    When the user selects an item in the 'Sort by' list and chooses 'Ascending' and clicks OK
    Then the user verifies that the data is sorted by the selected item in ascending order
    When the user undoes and redoes several times
    Then the user verifies that it works correctly
    When the user saves and closes the document
    And the user reopens the document and selects the data and clicks Data -> Sort again
    When the user changes the item in the 'Sort by' list to another one and chooses 'Descending' and clicks OK
    Then the user verifies that the data is sorted by the selected item in descending order

  Scenario: Save AutoText entry as a document
    When the user creates a text document
    And the user selects menu Edit -> Auto Text... or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText Entry and clicks "Auto Text -> Edit"
    Then a new document with AutoText is created in the main window
    When the user edits the AutoText, such as inserting some shape, graphic, or OLE
    Then the save as dialog pops up
    When the user inputs a name and selects doc type and clicks OK
    Then the user verifies that the file is saved successfully

  Scenario: Traveling between Input Fields using Keyboard
    Given the user is traveling from one input field to the next using the TAB key or the previous one using the SHIFT-TAB key
    When the user starts AOO Writer
    Then the user verifies that it starts successfully
    When the user creates a new field by "Create -> Field -> Others..."
    Then the user verifies that the reference was inserted in frame successfully
    When the user inserts two variable input fields
    Then the user verifies that when traveling, the complete content of the input field is selected
    When the user uses the keyboard with the CTRL-TAB key
    Then the user verifies that a TAB character is inserted inside an input field
