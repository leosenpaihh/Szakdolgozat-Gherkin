# Cluster: 9
# AI: DEEPSEEK
# Tesztesetek száma: 8

Feature: Pure text formatting effects in Writer documents

Background:
Given AOO is open

Scenario Outline: Apply and persist <effect> effect in Writer document
Given a new writer document is created successfully
When some text is inserted and <effect> effect is set successfully
And the document is saved to <format>, closed and reopened
Then the <effect> effect is the same as the setting in step 2
And the document is closed successfully
Examples:
| effect | format |
| blink | odt |
| blink | doc |
| outline | odt |
| outline | doc |
| hidden | odt |
| hidden | doc |
| relief | odt |
| relief | doc |
| shadow | odt |
| shadow | doc |
| font size | odt |
| font size | doc |

Scenario Outline: Apply and persist emphasis effect in Writer document
Given a new text document is created successfully
When some text is inserted and emphasis effect is set as ACCENT_ABOVE successfully
And the emphasis effect is changed for 8 times, setting ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE successfully
And the document is saved to <format>, closed and reopened
Then the emphasis effect is the same as the settings in step 2 and 3
And the document is closed successfully
Examples:
| format |
| odt |
| doc |

Scenario Outline: Apply and persist pure text position in Writer document
Given a new writer document is created successfully
When some text is inserted and position is set as superscript successfully
And the position is changed for 2 times, setting superscript, subscript, normal successfully
And the document is saved to <format>, closed and reopened
Then the pure text position is the same as the settings in step 2 and 3
And the document is closed successfully
Examples:
| format |
| odt |
| doc |