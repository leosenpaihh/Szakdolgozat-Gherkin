# Csoport: 198
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Input Field Cursor Traveling and Interaction

Background:
Given AOO Writer is opened successfully

Scenario: Test AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields
Given I create a new field by navigating to Create, Field, Others
And I switch to the Functions tab
And I select Input field in the Type list
And I type the help tip text and click Insert and OK
When I enter text into the text area
Then cursor traveling is possible at the beginning of the Input Field
And the cursor can be placed right behind the Input Field to insert text
And similar cursor traveling is possible at the end of the Input Field
When the cursor is inside the Input Field
Then entering and leaving the Input Field is indicated by a bounding rectangle

Scenario: Test AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields
Given I create a new field by navigating to Create, Field, Others
And the reference is inserted in the frame successfully
When I enter text into the text area
Then cursor traveling is possible at the beginning of the Input Field
And the cursor can be placed right behind the Input Field to insert text
And similar cursor traveling is possible at the end of the Input Field
When the cursor is inside the Input Field
Then entering and leaving the Input Field is indicated by a bounding rectangle
