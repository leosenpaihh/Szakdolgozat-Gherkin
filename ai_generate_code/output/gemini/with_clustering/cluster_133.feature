# Cluster: 133
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Character and background color preservation in AOO Writer

Background:
Given AOO is open
And a new writer document is created

Scenario Outline: Verify text formatting preservation
Given text is inserted into the document
And the <property> is set to a specific color
When the document is saved as <format>, closed, and reopened
Then the <property> remains the same as the original setting
And AOO is closed successfully

Examples:
| property | format |
| character color | odt |
| character color | doc |
| background color | odt |
| background color | doc |