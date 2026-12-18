# Cluster: 171
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-93_Table-Background_color.html
Feature: Table background color setting

  Scenario: Verify table background color persists after saving to ODT and reopening
    Given Open AOO
    When New a writer document
    Then New successfully
    When Insert a table,and set table background color
    Then table background color is setting successfully
    When save to odt,close and reopen,check the table background
    Then the table backcolor is same with step2
    When Close AOO
    Then Close successfully

# Source: AOOTest-92_Table-Row_Height.html
Feature: Table row height setting persistence

Scenario: Verify table row height setting is preserved after saving to ODT, closing, and reopening
Given Open AOO
When New a writer document
Then a text document is newed successfully
When Insert a table
Then Inserted successfully
When set table first row height,and check off autoheight
Then setting successfully
When save to odt,close and reopen the odt document
Then can save,close and reopen
When check the table first row height setting
Then the table row height is same with step 2 setting,and autoheight is not checked.
When close AOO
Then close successfully

# Source: AOOTest-95_Table-Border.html
Feature: Table Border Setting

  Scenario: Set and verify table border settings in Writer document
    Given open AOO
    When new a writer document
    Then new successfully
    When insert table, and set table border topline, bottomline, leftline, rightline, horizontalline, verticalline, include line color, line style
    Then setting successfully
    When save to odt, close and reopen to check the table border setting
    Then the table border setting is same with step2 setting
    When close AOO
    Then close successfully

