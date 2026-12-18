# Csoport: 133
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Text formatting persistence in AOO Writer

Background:
Given the user has opened AOO Writer
And a new writer document is created successfully

Scenario Outline: Verify text formatting persistence
Given the user inserts text and sets the <property> to <value>
When the document is saved as "odt", closed, and reopened
Then the <property> remains as <value>
And the document is saved as "doc", closed, and reopened
Then the <property> remains as <value>
And AOO is closed successfully

Examples:
| property          | value |
| character color   | set   |
| background color  | set   |
