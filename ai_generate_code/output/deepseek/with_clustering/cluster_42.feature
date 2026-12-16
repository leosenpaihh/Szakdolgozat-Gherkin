# Cluster: 42
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Validity Cell Range Input

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario Outline: Input value into shrink window for cell range validity
    When the user clicks 'Data-)Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to the 'Criteria' tab
    And selects '<allow_value>' from 'Allow'
    And clicks the 'Shrink' button
    Then the shrink window pops up
    When the user directly inputs '<range_value>' into the shrink window
    And clicks the 'Shrink' button
    Then the shrink window closes and switches back to the 'Validity' dialog
    When the user clicks 'OK' in the 'Validity' dialog
    And inputs a legal character into the cell to check if the criteria works
    Then the criteria works normally

    Examples:
      | allow_value | range_value        |
      | Cell range  | $A.$C$12:$E$15     |