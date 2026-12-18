# Csoport: 166
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Table formatting and content tests

  Scenario: Set table border spacing to content
    Given AOO is open
    When I create a new writer document
    Then the new document is created successfully
    When I insert a table and set all table cell border spacing to content
    Then the border spacing is set successfully
    When I save to odt, close and reopen to check the table cell border spacing to content
    Then the setting matches step 2
    When I save to doc, close and reopen to check the table cell border spacing to content
    Then the setting matches step 2
    When I close AOO
    Then AOO closes successfully

  Scenario: Insert break for table
    Given AOO is open
    When I create a new writer document
    Then the new document is created successfully
    When I insert a table and insert a column break after the table
    Then the break is inserted successfully
    When I repeat step 2 for 12 times and insert break as column_before, page_before, page_after, page_before&split_keep_together, page_endnote_before, page_envelop_before, page_firstpage_before, page_footnote_before
    Then the breaks are inserted successfully
    When I save to odt, close and reopen to check the inserted break for table
    Then the breaks match steps 2 and 3
    When I save to doc, close and reopen to check the inserted break for table
    Then the breaks match steps 2 and 3
    When I close AOO
    Then AOO closes successfully

  Scenario: Insert text in table
    Given AOO is open
    When I create a new writer document
    Then the new document is created successfully
    When I insert a table and input some text in a table cell
    Then the text is inserted successfully
    When I save to odt, close and reopen to check the text in table
    Then the text matches step 2
    When I save to doc, close and reopen to check the text in table
    Then the text matches step 2
    When I close AOO
    Then AOO closes successfully

  Scenario: Set table cell protect
    Given AOO is open
    When I create a new writer document
    Then the new document is created successfully
    When I insert a table and set all table cell protect
    Then the cell protection is set successfully
    When I save to odt, close and reopen to check the table cell protect setting
    Then the setting matches step 2
    When I save to doc, close and reopen to check the table cell protect setting
    Then the setting matches step 2
    When I close AOO
    Then AOO closes successfully
