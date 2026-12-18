# Cluster: 78
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Traveling between input fields

Background:
Given AOO Writer is started successfully

Scenario Outline: Navigate between input fields
Given the Fields dialog is opened via Menu - Insert - Fields - Others on pane Functions
And two <field_type> fields are inserted
When the user presses the TAB key
Then the next input field is selected with its complete content selected
When the user presses the SHIFT-TAB key
Then the previous input field is selected with its complete content selected
When the user presses the CTRL-TAB key
Then a TAB character is inserted inside the input field

Examples:
| field_type |
| input      |
| variable   |