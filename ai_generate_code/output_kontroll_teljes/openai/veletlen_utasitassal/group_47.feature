# Csoport: 47
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Document Operations

  Scenario Outline: Sorting data in a document
    Given Launch application then create a sc document.
    When Input some data then click Data-)Sort in main menu.
    Then Sort dialog pops up.
    When Select an item in 'Sort by' list and choose '<order>' then click OK.
    Then Verify data is sorted by the selected item <order>.
    When Undo * Redo for several times.
    Then Work correctly.
    When Save and close document.
    When Re-open document and select the data and click Data-)Sort again.
    When In Sort dialog, change another item in 'Sort by' list and choose '<alternate_order>' and click OK.
    Then Verify data is sorted by the selected item <alternate_order>.

    Examples:
      | order      | alternate_order |
      | Ascending  | Descending      |

  Scenario: Saving AutoText in a document
    Given Create a Text Document
    When Select menu Edit-)Auto Text... or press Ctrl+F3
    Then Auto Text dialog pops up
    When Select an Autotext Entry and Click “Auto Text-)Edit”
    Then A new document with Auto text will be created in main window.
    When Edit auto text, such as, insert some shape, graphic, ole
    Then Save as dialog pops up
    When Input name and select doc type, OK, reopen the file
    Then Save successfully

  Scenario: Traveling between input fields
    Given Open AOO
    When Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Insert two variable input fields
    Then When traveling the complete content of the Input Field is selected
    When Using the keyboard the CTRL-TAB-Key have to be used.
    Then Insert a TAB character inside an Input Field
