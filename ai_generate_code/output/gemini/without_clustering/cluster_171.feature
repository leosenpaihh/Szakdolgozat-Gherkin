# Cluster: 171
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-93_Table-Background_color.html
Feature: Table background color setting

  Background: Open AOO
    Given New a writer document
    Then New successfully

  Scenario: Verify table background color persistence after saving to ODT
    Given Insert a table,and set table background color
    Then table background color is setting successfully
    When save to odt,close and reopen,check the table background
    Then the table backcolor is same with step2
    And Close AOO
    Then Close successfully

# Source: AOOTest-92_Table-Row_Height.html
Feature: AOOTest-92_Table-Row_Height

Scenario: Test set table row height
Given a text document is newed successfully
When I insert a table
And I set table first row height and check off autoheight
And I save to odt, close and reopen the odt document
Then the table row height is same with step setting and autoheight is not checked
And I close AOO successfully

# Source: AOOTest-95_Table-Border.html
Feature: Table border settings in AOO

  Scenario: Verify table border settings are preserved after save and reopen
    Given Open AOO
    And New a writer document
    When insert table, and set table border topline, bottomline, leftline, rightline, horizontalline, verticalline, include line color, line style
    Then setting successfully
    When save to odt, close and reopen to check the table border setting
    Then the table border setting is same with step2 setting
    And close AOO
    And close successfully

