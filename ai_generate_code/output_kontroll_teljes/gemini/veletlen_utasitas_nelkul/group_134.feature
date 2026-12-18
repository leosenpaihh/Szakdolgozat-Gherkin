# Csoport: 134
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html

Feature: Text to Table Conversion

Scenario: Convert text to table
Given a text document with data separated by blank, tab, or comma
When I select the data
And I navigate to Table menu
And I select Convert to Text to Table
Then the Convert Text to Table dialog pops up
When I choose an option for separate text and click OK
Then the text is converted to a table successfully
And I can undo and redo the action successfully

Feature: Text Input Field Navigation

Background:
Given AOO is open

Scenario: Traveling between input fields with keyboard
Given I have started AOO Writer
When I open the Fields dialog via Menu Insert Fields Others on pane Functions
Then the reference is inserted in the frame
When I insert two input fields
Then the content of the input field is selected when traveling
When I use the TAB key to travel to the next field
And I use the SHIFT-TAB key to travel to the previous field
And I use the CTRL-TAB key
Then a TAB character is inserted inside the input field
