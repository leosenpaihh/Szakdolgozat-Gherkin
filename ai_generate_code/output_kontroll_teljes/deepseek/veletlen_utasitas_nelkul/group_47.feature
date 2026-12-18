# Csoport: 47
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Sort Criteria Sort first by

  Scenario: Sort data by selected criterion ascending and descending
    Given launch application then create a sc document
    When input some data then click Data-Sort in main menu
    Then sort dialog pops up
    When select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then verify data is sorted by the selected item ascending
    When undo and redo for several times
    Then work correctly
    When save and close document
    And re-open document and select the data and click Data-Sort again
    And in Sort dialog change another item in 'Sort by' list and choose 'Descending' and click OK
    Then verify data is sorted by the selected item descending

Feature: AutoText Save autotext as DOC

  Scenario: Save autotext entry as DOC document
    Given create a Text Document
    When select menu Edit-Auto Text or press Ctrl+F3
    Then Auto Text dialog pops up
    When select an Autotext Entry and click "Auto Text-Edit"
    Then a new document with Auto text will be created in main window
    When edit auto text such as insert some shape graphic ole
    Then save as dialog pops up
    When input name and select doc type OK reopen the file
    Then save successfully

Feature: User Variable Input Field Traveling between Input Fields

  Background:
    Given traveling from one Input Field to the next respectively previous one with the keyboard is possible via TAB-Key respectively via SHIFT-TAB-Key
    And Open AOO

  Scenario: Travel between input fields using keyboard
    Given start AOO Writer
    Then start successfully
    When create a new field by "Create-Field-Others..."
    Then the reference was inserted in Frame successfully
    When insert two variable input fields
    Then when traveling the complete content of the Input Field is selected
    When using the keyboard the CTRL-TAB-Key have to be used
    Then insert a TAB character inside an Input Field
