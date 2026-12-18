# Csoport: 81
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content of input fields

Background:
Given AOO is opened

Scenario: AOOTest-2023 User Variable Input Field
Given I start AOO Writer
And I open the Fields dialog by navigating to Menu - Insert - Fields - Others on pane Functions
And I switch to the Variables Tab and select User Field Variables in the Type list area
When I perform edit operations such as inserting or deleting text while the cursor is inside an Input Field
Then only text content shall be inserted into Input Fields
And applying formatting while the cursor is inside an Input Field is successful
When I insert a New Paragraph character or press the ENTER-Key inside an Input Field
Then it shall result in an insertion of a line break
When I perform Undo/Redo several times inside the input field
Then Undo/Redo is successful
When I save and load the document containing Input Fields
Then the document should save and load successfully

Scenario: AOOTest-2016 Text Input Field
Given I start AOO Writer
And I open the Fields dialog by navigating to Menu - Insert - Fields - Others on pane Functions and switch to Function Tab
And I type text for the help tip and click Insert
When I perform edit operations such as inserting or deleting text while the cursor is inside an Input Field
Then only text content shall be inserted into Input Fields
And applying formatting while the cursor is inside an Input Field is successful
When I insert a New Paragraph character or press the ENTER-Key inside an Input Field
Then it shall result in an insertion of a line break
When I perform Undo/Redo several times inside the input field
Then Undo/Redo is successful
When I save and load the document containing Input Fields
Then the document should save and load successfully
