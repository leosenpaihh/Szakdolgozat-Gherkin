# Csoport: 78
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between Input Fields

Background:
Given AOO Writer is started successfully

Scenario Outline: Navigate between input fields using the keyboard
Given the user has opened the Fields dialog via Menu - Insert - Fields - Others on pane Functions
And the user has inserted two <field_type> input fields
When the user presses the TAB key to travel to the next input field
Then the complete content of the input field is selected
And pressing CTRL-TAB inserts a TAB character inside the input field

Examples:
| field_type |
| Input Field |
| User Variable Input Field |
