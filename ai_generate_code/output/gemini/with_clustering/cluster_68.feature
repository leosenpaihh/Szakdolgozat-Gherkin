# Cluster: 68
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Text Formatting Persistence in AOO Writer

Background:
Given AOO is opened

Scenario Outline: Test text formatting persistence
Given I create a new writer document
When I apply <format_type> setting "<setting_value>" to text
And I save the document as "<format>"
And I close and reopen the document
Then the text formatting should remain "<setting_value>"
And I close AOO

Examples: Strikethrough
| format_type | setting_value | format |
| strikethrough | BOLD | odt |
| strikethrough | BOLD | doc |
| strikethrough | DONTKNOW | odt |
| strikethrough | DONTKNOW | doc |
| strikethrough | DOUBLE | odt |
| strikethrough | DOUBLE | doc |
| strikethrough | NONE | odt |
| strikethrough | NONE | doc |
| strikethrough | SINGLE | odt |
| strikethrough | SINGLE | doc |
| strikethrough | SLASH | odt |
| strikethrough | SLASH | doc |
| strikethrough | X | odt |
| strikethrough | X | doc |

Examples: Spacing
| format_type | setting_value | format |
| spacing | condensed | odt |
| spacing | condensed | doc |
| spacing | expanded | odt |
| spacing | expanded | doc |
| spacing | normal | odt |
| spacing | normal | doc |

Examples: Underline
| format_type | setting_value | format |
| underline | DOUBLE | odt |
| underline | DOUBLE | doc |
| underline | WAVE | odt |
| underline | WAVE | doc |
| underline | SMALLWAVE | odt |
| underline | SMALLWAVE | doc |
| underline | SINGLE | odt |
| underline | SINGLE | doc |
| underline | NONE | odt |
| underline | NONE | doc |
| underline | LONGDASH | odt |
| underline | LONGDASH | doc |
| underline | DOUBLEWAVE | odt |
| underline | DOUBLEWAVE | doc |