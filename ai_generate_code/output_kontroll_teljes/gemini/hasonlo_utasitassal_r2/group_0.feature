# Csoport: 0
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Field Name Visibility in Input Fields

Background:
Given AOO Writer is started successfully

Scenario Outline: Verify that field names are not shown for input fields
When I create a new field via "Create->Field->Others..."
And I select the "Input field" type in the "Functions" tab
And I type "<help_tip>" as the help tip text
And I click the "Insert" button
And I click the "OK" button
Then the reference is inserted in the frame successfully
And the field name is not shown in the text area

Examples:
| help_tip |
|          |
| Sample Tip |
