# Csoport: 171
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table settings persistence in ODT documents

Scenario: Table background color setting persists after saving to ODT, closing, and reopening
  Given AOO is open
  When a new writer document is created
  Then the new writer document is created successfully
  When a table is inserted and its background color is set
  Then the table background color is set successfully
  When the document is saved to ODT, closed, and reopened
  Then the table background color setting is checked
  And the table background color is the same as in step 2
  When AOO is closed
  Then AOO is closed successfully

Scenario: Table row height setting persists after saving to ODT, closing, and reopening
  Given AOO is open
  When a new writer document is created
  Then the text document is created successfully
  When a table is inserted
  Then the table is inserted successfully
  When the first row height is set and autoheight is unchecked
  Then the row height setting is applied successfully
  When the document is saved to ODT, closed, and reopened
  Then the document can be saved, closed, and reopened
  When the table first row height setting is checked
  Then the table row height is the same as in step 2
  And autoheight is not checked
  When AOO is closed
  Then AOO is closed successfully

Scenario: Table border setting persists after saving to ODT, closing, and reopening
  Given AOO is open
  When a new writer document is created
  Then the new writer document is created successfully
  When a table is inserted and its border is set with top line, bottom line, left line, right line, horizontal line, vertical line, line color, and line style
  Then the table border setting is applied successfully
  When the document is saved to ODT, closed, and reopened
  Then the table border setting is checked
  And the table border setting is the same as in step 2
  When AOO is closed
  Then AOO is closed successfully
