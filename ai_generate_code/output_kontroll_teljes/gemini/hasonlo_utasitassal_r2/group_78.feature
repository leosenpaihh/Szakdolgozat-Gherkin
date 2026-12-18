# Csoport: 78
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between input fields

Background:
Given AOO Writer is started successfully

Scenario Outline: Traveling between input fields in AOO
Given the user opens the Fields dialog by Menu - Insert - Fields - Others on pane Functions
And the user inserts two <field_type> fields
When the user presses the TAB key
Then the next input field is selected with its complete content
When the user presses the SHIFT-TAB key
Then the previous input field is selected with its complete content
When the user presses the CTRL-TAB key
Then a TAB character is inserted inside the input field

Examples:
| field_type |
| Input |
| Variable Input |
