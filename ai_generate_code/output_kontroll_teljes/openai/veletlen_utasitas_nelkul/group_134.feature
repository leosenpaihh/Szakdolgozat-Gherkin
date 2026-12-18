# Csoport: 134
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html

Feature: Convert text to table

  Background:
    Given the user is on the AOO application

  Scenario: Convert text to table
    Given the user creates a new text document and inputs some data separated by blank or tab
    When the user selects the menu "Table -> Convert -> Text to Table"
    Then the Convert Text to Table dialog should pop up
    When the user chooses an option for separating text according to their input and clicks OK
    Then the text should be converted to a table successfully
    When the user uses the undo/redo feature
    Then the action should be successful
    And the manual importance should be displayed

Feature: Traveling between input fields

  Background:
    Given the user is on the AOO application

  Scenario: Traveling between input fields
    Given the user opens AOO Writer
    Then the application should start successfully
    When the user opens the Fields dialog by navigating to "Menu - Insert - Fields - Others"
    Then the reference should be inserted in the frame successfully
    When the user inserts two input fields
    Then when traveling between fields, the complete content of the input field should be selected
    When the user uses the keyboard and presses the CTRL-TAB key
    Then a TAB character should be inserted inside the input field
