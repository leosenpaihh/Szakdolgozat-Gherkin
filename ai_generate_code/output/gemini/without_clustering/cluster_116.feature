# Cluster: 116
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
Feature: Table Alignment and Margin with Page

Scenario: Test set table alignment and margin with page
Given Open AOO
And New a writer document
When insert a table and set table alignment as manual with left, right, below, and above spacing to page
And repeat the process 5 times setting table alignment as automatic, center, left, right, and from left
And save to odt, close and reopen the document
Then the table alignment and spacing to margin should match the settings defined in the previous steps
And close AOO

# Source: AOOTest-97_Table-Shadow.html
Feature: Table Shadow

  Scenario: Test set table shadow
    Given Open AOO
    When New a writer document
    Then new successfully
    And insert a table and set table shadow ,include shadow width,shadow color,shadow location_bottom right
    Then set successfully
    And repeat step 2 for 4 times,and set shadow location as bottom left,top right,top left,none
    Then set successfully
    And save to odt,close and reopen to check the tables shadow settging
    Then the tables setting is same with step2&3 setting 
    And close AOO
    Then close successfully

