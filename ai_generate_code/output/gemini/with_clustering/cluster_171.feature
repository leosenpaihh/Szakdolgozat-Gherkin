# Cluster: 171
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Table formatting persistence in AOO Writer

Background:
Given AOO is opened

Scenario Outline: Test table formatting persistence after saving and reopening
Given a new writer document is created
And a table is inserted
And the table <property> is set to "<value>"
When the document is saved to ODT, closed, and reopened
Then the table <property> should be "<value>"
And AOO is closed

Examples:
| property          | value                                                                           |
| background color  | specified color                                                                 |
| row height        | custom height with autoheight disabled                                          |
| border properties | topline, bottomline, leftline, rightline, horizontalline, verticalline and style |