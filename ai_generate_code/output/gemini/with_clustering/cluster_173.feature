# Cluster: 173
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 173
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-298_Chart_Dialog_Cancel_Back.html
Feature: Chart Dialog Cancel and Back functionality

  Scenario: Test the cancel and back button work correctly
    Given the application is launched and a SC document is created
    And some data is input in several columns and rows
    When the user selects the data and clicks the insert chart menu or icon
    And a chart type is selected and the next button is clicked
    Then the user should be switched to the next tab
    When the user clicks the Back button
    Then the application should navigate back to the chart type tab
    When the user clicks the Cancel button
    Then the dialog should close correctly

