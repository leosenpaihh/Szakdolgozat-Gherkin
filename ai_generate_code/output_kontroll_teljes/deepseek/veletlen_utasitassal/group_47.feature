# Csoport: 47
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Sort Criteria and AutoText and Input Field Navigation
  Background:
    Given the application is launched

  Scenario: Sort data using sort criteria and undo/redo
    Given a new sc document is created
    When some data is entered
    And Data -> Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in the 'Sort by' list
    And 'Ascending' is chosen
    And OK is clicked
    Then the data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    And the data is selected
    And Data -> Sort is clicked again
    And another item is selected in the 'Sort by' list
    And 'Descending' is chosen
    And OK is clicked
    Then the data is sorted by the selected item descending

  Scenario: Save AutoText as DOC
    Given a new Text Document is created
    When Edit -> Auto Text is selected from the menu or Ctrl+F3 is pressed
    Then the Auto Text dialog pops up
    When an AutoText entry is selected
    And "Auto Text -> Edit" is clicked
    Then a new document with AutoText is created in the main window
    When the AutoText is edited by inserting a shape, graphic, or OLE object
    Then a Save As dialog pops up
    When a name is entered and the doc type is selected
    And OK is clicked
    And the file is reopened
    Then the save is successful

  Scenario: Navigate between Input Fields with keyboard
    Given AOO Writer is started
    When a new field is created via "Create -> Field -> Others..."
    Then the reference is inserted in the frame successfully
    When two variable input fields are inserted
    Then the complete content of the Input Field is selected when traveling
    When the CTRL-TAB key is used with the keyboard
    Then a TAB character is inserted inside an Input Field
