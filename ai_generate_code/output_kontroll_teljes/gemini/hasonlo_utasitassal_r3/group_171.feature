# Csoport: 171
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table settings persistence in AOO Writer

Background:
Given AOO is open

Scenario Outline: Test table property persistence after saving and reopening
Given a new writer document
And I insert a table
And I set the <property> to <value>
When I save the document as odt
And I close and reopen the document
Then the table <property> should remain as <value>
And I close AOO

Examples:
| property | value |
| background color | custom color |
| row height | fixed height with autoheight disabled |
| borders | all lines with custom color and style |
