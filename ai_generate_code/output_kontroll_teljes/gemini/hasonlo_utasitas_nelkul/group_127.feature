# Csoport: 127
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: Edit of input fields in read-only mode

Background:
Given AOO is open

Scenario: In-place editing of Input Fields in read-only mode for Text Input Field
Given I start AOO Writer
When I create a new Input field by navigating to Create, Field, Others, selecting the Functions tab, choosing Input field, typing a help tip, and clicking Insert then OK
And I save the document as an .odt file and change the file property to read-only
And I open the document in read-only mode
And I edit the input field
Then I should be able to edit the Input Field in read-only mode
And the field shadings for Input Fields should be visible

Scenario: In-place editing of Input Fields in read-only mode for User Variable Input Field
Given I start AOO Writer
When I create a new field by navigating to Create, Field, Others
And I save the document as an .odt file and change the file property to read-only
And I open the document in read-only mode
And I edit the input field
Then I should be able to edit the Input Field in read-only mode
And the field shadings for Input Fields should be visible
