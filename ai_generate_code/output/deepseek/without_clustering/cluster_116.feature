# Cluster: 116
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
Feature: Table Alignment and Margin with Page

Scenario: Test set table alignment and margin with page
  Given Open AOO
  When New a writer document
  Then new successfully
  When insert a table,and set table alignment as manual,table left,right.,below.,above spacing to page(if can)
  Then setting successfully
  When repeat step 2 for 5 times,and set table alignment as automatic,center,left,right,from left
  Then setting successfully
  When save to odt,close and reopen to check the table alignment and spacing to margin
  Then same with setting in step2&3
  When close AOO
  Then close successfully

# Source: AOOTest-97_Table-Shadow.html
Feature: Table Shadow Settings

  Scenario: Verify table shadow settings persist after saving and reopening an ODT document
    Given AOO is opened
    When a new writer document is created
    Then the new document is created successfully
    When a table is inserted and table shadow is set including shadow width, shadow color, and shadow location bottom right
    Then the table shadow is set successfully
    When step 2 is repeated for 4 times and shadow location is set as bottom left, top right, top left, none
    Then the table shadow is set successfully for each repetition
    When the document is saved to odt, closed, and reopened to check the table shadow settings
    Then the table settings are the same as in step 2 and step 3 settings
    When AOO is closed
    Then AOO is closed successfully

