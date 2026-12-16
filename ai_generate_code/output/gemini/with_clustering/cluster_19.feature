# Cluster: 19
# AI: GEMINI
# Tesztesetek száma: 3

Feature: OpenOffice Table and Text Formatting Tests

Background:
Given AOO is open

Scenario: AOOTest-96 Table Repeat Heading
Given a new writer document
When I insert a table and set the first row as a repeat heading
And I save the document as odt
And I close and reopen the document
Then the table first row should be a repeat heading
And I close AOO

Scenario Outline: AOOTest-167 Pure Text Font Name
Given a new text document
When I input text and set the font name as "<font_name>"
And I save to "<format>"
And I close and reopen the document
Then the font name should be "<font_name>"
And I close AOO

Examples:
| font_name | format |
| Times New Roman | odt |
| Times New Roman | doc |
| Arial Black | odt |
| Arial Black | doc |
| Aharoni | odt |
| Aharoni | doc |
| Agency FB | odt |
| Agency FB | doc |
| Algerian | odt |
| Algerian | doc |
| Andalus | odt |
| Andalus | doc |
| Bodoni MT Black | odt |
| Bodoni MT Black | doc |
| BatangChe | odt |
| BatangChe | doc |
| Britannic Bold | odt |
| Britannic Bold | doc |
| Cooper Black | odt |
| Cooper Black | doc |
| DaunPenh | odt |
| DaunPenh | doc |
| Estrangelo Edessa | odt |
| Estrangelo Edessa | doc |
| Wingdings | odt |
| Wingdings | doc |
| Rage Italic | odt |
| Rage Italic | doc |
| Symbol | odt |
| Symbol | doc |
| Tw Cen MT Condensed Extra Bold | odt |
| Tw Cen MT Condensed Extra Bold | doc |
| Vivaldi | odt |
| Vivaldi | doc |
| SimSun | odt |
| SimSun | doc |
| Lucida Bright | odt |
| Lucida Bright | doc |

Scenario Outline: AOOTest-102 Table Name
Given a new text document
When I insert a table and set the table name
And I save to "<format>"
And I close and reopen the document
Then the table name should remain as set
And I close AOO

Examples:
| format |
| odt |
| doc |