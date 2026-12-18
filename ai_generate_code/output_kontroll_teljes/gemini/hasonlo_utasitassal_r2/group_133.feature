# Csoport: 133
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Text Formatting Persistence in Apache OpenOffice

Background:
Given AOO is open

Scenario Outline: Verify text formatting persistence after saving and reopening
Given a new writer document is created
When the user inserts text and sets the <formatting_type>
And the document is saved to ODT, closed, and reopened
Then the <formatting_type> remains the same as initially set
And the document is saved to DOC, closed, and reopened
Then the <formatting_type> remains the same as initially set
And the AOO application is closed successfully

Examples:
| formatting_type |
| character color |
| background color |
