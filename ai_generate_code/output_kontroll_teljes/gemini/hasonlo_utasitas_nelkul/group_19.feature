# Csoport: 19
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: AOO Table and Font Properties Validation

Background:
Given AOO is open

Scenario: AOOTest-96_Table-RepeatHeading
Given a new writer document
When I insert a table and set the first row as a repeat heading
And I save the document to ODT format
And I close and reopen the document
Then the table first row should be a repeat heading
And I close AOO

Scenario: AOOTest-167_PureText-FontName
Given a new text document
When I input some text and set the font name to Times New Roman
And I set 18 different font names to the text
| Font Name |
| Arial Black |
| Aharoni |
| Agency FB |
| Algerian |
| Andalus |
| Bodoni MT Black |
| BatangChe |
| Britannic Bold |
| Cooper Black |
| DaunPenh |
| Estrangelo Edessa |
| Wingdings |
| Rage Italic |
| Symbol |
| Tw Cen MT Condensed Extra Bold |
| Vivaldi |
| SimSun |
| Lucida Bright |
And I save the document to ODT format
And I close and reopen the document
Then the font names should match the settings
And I save the document to DOC format
And I close and reopen the document
Then the font names should match the settings
And I close AOO

Scenario: AOOTest-102_Table-TableName
Given a new text document
When I insert a table and set the table name
And I save the document to ODT format
And I close and reopen the document
Then the table name should match the setting
And I save the document to DOC format
And I close and reopen the document
Then the table name should match the setting
And I close AOO
