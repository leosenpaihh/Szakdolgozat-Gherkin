# Csoport: 198
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Input Field Interaction

Background:
Given AOO Writer is started successfully

Scenario Outline: Verify cursor navigation and visibility for input fields
Given a new field is created as "<field_type>"
And the reference is inserted successfully
When I enter text in the text area
Then cursor traveling is possible at the beginning of the Input Field
And the cursor can be placed right behind the Input Field to insert text
And similar cursor traveling is possible at the end of the Input Field
When the cursor is inside the Input Field
Then a bounding rectangle is drawn around the Input Field to indicate focus

Examples:
| field_type |
| Input field |
| User variable input field |
