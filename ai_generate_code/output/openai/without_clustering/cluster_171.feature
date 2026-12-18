# Cluster: 171
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-93_Table-Background_color.html
Feature: Test Table background color setting

  Background:
    Given Open AOO

  Scenario: Validate table background color setting
    When New a writer document
    Then New successfully
    When Insert a table, and set table background color
    Then table background color is setting successfully
    When save to odt, close and reopen
    Then the table backcolor is same with step2
    When Close AOO
    Then Close successfully

# Source: AOOTest-92_Table-Row_Height.html
Feature: Test set table row height

  Background:
    Given Open AOO

  Scenario: Check row height setting in a table after saving and reopening
    When I create a new writer document
    Then a text document is newed successfully
    When I insert a table
    Then inserted successfully
    When I set the table first row height and check off autoheight
    Then setting successfully
    When I save to odt, close and reopen the odt document
    Then I can save, close and reopen
    When I check the table first row height setting
    Then the table row height is the same as step 2 setting and autoheight is not checked
    When I close AOO
    Then close successfully

# Source: AOOTest-95_Table-Border.html
Feature: Table Border Settings in AOO

  Background:
    Given Open AOO

  Scenario: Test setting table border
    When I create a new writer document
    Then I should see "New successfully"
    
    When I insert a table and set the table border with topline, bottomline, leftline, rightline, horizontalline, and verticalline including line color and line style
    Then I should see "setting successfully"
    
    When I save to odt, close AOO, and reopen it
    Then I should see "the table border setting is same with step2 setting"

    When I close AOO
    Then I should see "close successfully"

