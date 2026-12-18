# Csoport: 134
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html

Feature: Convert Text to Table and Input Field Navigation

Scenario: Convert text to table
Given a new text document is created
When input data separated by blank, tab, or comma and selected
And the Table->Convert->Text to Table menu is selected
Then the Convert Text to Table dialog pops up
When an option for separating text is chosen according to the input
Then the Convert Text to Table is successful
When Undo/Redo is performed
Then it is successful
And the result is marked as Manual with Importance

Scenario Outline: Travel between Input Fields using keyboard
Given AOO Writer is started successfully
When the Fields dialog is opened via Menu - Insert - Fields - Others on pane Functions
Then the reference is inserted in Frame successfully
When two input fields are inserted
Then traveling selects the complete content of the Input Field
When using the keyboard, CTRL-TAB-Key is used
Then a TAB character is inserted inside an Input Field
Examples:
| traveling |
| Traveling from one Input Field to the next respectively previous one with the keyboard is possible via TAB-Key respectively via SHIFT-TAB-Key |
