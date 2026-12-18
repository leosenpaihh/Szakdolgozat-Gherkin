# Csoport: 119
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field Microsoft Word Binary Filter

Background:
Given AOO Writer is started successfully

Scenario Outline: Verify Input Field behavior with Microsoft Word binary filter
Given I create a new field via Create->Field->Others
And I switch to Functions Tab
And I select Input field in the Type list area
And I type <help_text> as help tip
And I click Insert button
And I click OK button
Then the reference should be inserted in Frame successfully
When I save as .doc file
And I open the file in MS Office
Then the input field should be exported as <expected_export>

Examples:
| help_text | expected_export |
| "" | Microsoft Word FORMTEXT field |
| "Tooltip text" | Microsoft Word FILLIN field |
