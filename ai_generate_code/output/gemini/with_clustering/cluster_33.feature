# Cluster: 33
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Manual Breaks management in AOO Writer

Background:
Given AOO Writer is started successfully

Scenario Outline: Manage breaks in document
When I input "<text>" followed by a <break_type>
And I move the cursor to the end of the line
And I press Delete to delete the <break_type>
Then the string in the next line moves to the end of the previous line
And I save the document as "<format>"
Then the <break_type> should be successfully managed

Examples:
| text  | break_type | format |
| Page1 | page break | ODT    |
| Page1 | page break | DOC    |
| Line1 | line break | ODT    |
| Line1 | line break | DOC    |