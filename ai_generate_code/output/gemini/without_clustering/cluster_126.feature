# Cluster: 126
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
Feature: Writer Chart Legend Position and Size AutoFit

Scenario: Verify Chart Legend Position and Size settings
Given a new text document is created
And a chart is created in the document
When I select the legend inside the chart
Then the legend should be selected
When I right click on the legend
Then the context menu should contain 'Position and Size...'
When I choose 'Position and Size...' from the context menu
Then the 'Position and Size' dialog should be displayed
When I change the 'Base Point' to the bottom-left
And I change 'Position Y' to '0' and leave the spin box
Then the 'Position Y' value should be '0.62'
When I change 'Position X' to '0' and leave the spin box
Then the 'Position X' value should be '0.81'
When I change the 'Base Point' to the middle-center
Then the 'Position Y' value should be '0.31'
When I change 'Position Y' to '100' and leave the spin box
Then the 'Position Y' value should be '3.23'
When I change 'Position X' to '100' and leave the spin box
Then the 'Position X' value should be '5.90'
When I press the 'Cancel' button
Then the dialog should be closed

# Source: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
Feature: Writer Chart Wall Position and Size AutoFit

  Scenario: Verify Chart Wall Position and Size functionality
    Given a new text document is created
    And a chart is created in the document
    When the user selects the Wall inside the chart
    And right clicks on the Wall
    And chooses the item Position and Size from the context menu
    Then the Position and Size dialog is displayed
    When the user sets Base Point in Position group to bottom-left
    And sets Position Y to 0
    Then the value in Position Y is 0.62
    When the user sets Position X to 0
    Then the value in Position X is 0.81
    When the user sets Base Point in Position group to middle-center
    Then the value in Position Y is 0.31
    When the user sets Position Y to 100
    Then the value in Position Y is 3.23
    When the user sets Position X to 100
    Then the value in Position X is 5.90
    When the user sets Base Point in Size group to bottom-left
    And sets Width to 0
    Then the value in Width is 0.01
    When the user sets Height to 0
    Then the value in Width is 0.02
    And the user unchecks Keep ratio
    When the user sets Width to 100
    Then the value in Width is 5.71
    When the user sets Height to 100
    Then the value in Height is 5.19
    And the user presses the Cancel button
    Then the dialog is closed

