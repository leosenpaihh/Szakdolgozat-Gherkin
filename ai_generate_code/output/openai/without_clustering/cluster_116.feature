# Cluster: 116
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
Feature: Test Table Alignment and Margin with Page

  Background:
    Given Open AOO

  Scenario: Verify table alignment and margin settings
    When New a writer document
    Then new successfully

    When insert a table, and set table alignment as manual, table left, right, below, above spacing to page
    Then setting successfully

    And repeat step 2 for 5 times, and set table alignment as automatic, center, left, right, from left
    Then setting successfully

    When save to odt
    And close and reopen to check the table alignment and spacing to margin
    Then same with setting in step 2 and 3

    When close AOO
    Then close successfully

# Source: AOOTest-97_Table-Shadow.html
Feature: Test Table Shadow in AOO

  Background:
    Given Open AOO

  Scenario: Test set table shadow
    When I create a new writer document
    Then the document is created successfully

    When I insert a table and set the table shadow with shadow width, shadow color, and shadow location bottom right
    Then the table shadow is set successfully

    When I repeat the above step for 4 times and set shadow location as bottom left, top right, top left, and none
    Then the table shadow is set successfully

    When I save to odt, close, and reopen to check the table's shadow setting
    Then the table's setting is the same as the previous settings

    When I close AOO
    Then AOO closes successfully

