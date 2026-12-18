# Csoport: 134
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html

Feature: Text to Table Conversion and Input Field Navigation

Scenario: Convert text to table in a text document
Given I have a text document with input data separated by blank, tab, or comma
When I select the data
And I navigate to Table - Convert - Text to Table
Then the Convert Text to Table dialog should appear
When I choose an option for the separator and click OK
Then the text should be converted to a table successfully
And the undo and redo actions should function correctly

Scenario Outline: Navigate between input fields using keyboard
Given I have started AOO Writer
And I have opened the Fields dialog via Menu - Insert - Fields - Others - Functions
When I insert <field_count> input fields
And I press <key_combination>
Then the <expected_result>

Examples:
| field_count | key_combination | expected_result |
| 2 | TAB | the complete content of the Input Field is selected |
| 2 | SHIFT-TAB | the complete content of the Input Field is selected |
| 2 | CTRL-TAB | a TAB character is inserted inside an Input Field |
