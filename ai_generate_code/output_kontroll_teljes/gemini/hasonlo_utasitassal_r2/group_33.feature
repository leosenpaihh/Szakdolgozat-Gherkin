# Csoport: 33
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Manual Breaks management in AOO Writer

Background:
Given AOO Writer is started successfully

Scenario Outline: Manage breaks in document
When I input "<text>" followed by a <break_type>
And I move the cursor to the end of the line
And I press Delete to remove the <break_type>
Then the content from the next line moves to the end of the previous line
And I save the document as "<format>"
Then the <break_type> should be handled correctly

Examples:
| text  | break_type  | format |
| Page1 | page break  | ODT    |
| Page1 | page break  | DOC    |
| Line1 | line break  | ODT    |
| Line1 | line break  | DOC    |
