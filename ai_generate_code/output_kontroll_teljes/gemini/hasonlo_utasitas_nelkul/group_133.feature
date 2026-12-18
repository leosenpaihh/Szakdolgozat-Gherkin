# Csoport: 133
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Pure Text Formatting

Scenario: Verify text character color persistence
Given Open AOO
When I create a new writer document
And I insert some text and set the character color
And I save to odt, close and reopen to check the character color
And I save to doc, close and reopen to check the character color
And I close AOO
Then the document is created successfully
And the character color setting is successful
And the character color remains the same in odt format
And the character color remains the same in doc format
And the AOO is closed successfully

Scenario: Verify text background color persistence
Given Open AOO
When I create a new writer document
And I insert some text and set background color
And I save to odt, close and reopen to check the text background color
And I save to doc, close and reopen to check the text background color
And I close AOO
Then the document is created successfully
And the background color setting is successful
And the background color remains the same in odt format
And the background color remains the same in doc format
And the AOO is closed successfully
