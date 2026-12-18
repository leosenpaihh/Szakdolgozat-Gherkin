# Csoport: 134
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html

Feature: Convert text to table and navigate input fields

  Scenario: Convert text to table
    Given New a Text Document ,input some data and separate them by blank or tab or ,select these data
    When Select menu Table-)Convert -)Text to Table 
    Then Convert Text to Table dialog pops up
    When Choose an option for separate text according your input, OK
    Then Convert Text to Table Successfully
    When Undo/Redo
    Then Successfully
    And Manual
    And Importance:

  Scenario: Traveling between input fields
    Given Start AOO Writer
    Then Start Successfully.
    When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
    Then The reference was inserted in Frame successfully
    When Insert two input fields
    Then When traveling the complete content of the Input Field is selected
    When Using the keyboard the CTRL-TAB-Key have to be used.
    Then Insert a TAB character inside an Input Field
    But Traveling  from one Input Field to the next respectively previous one  with the  keyboard is possible via TAB-Key respectively via  SHIFT-TAB-Key.
    And Open AOO
