# Cluster: 173
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 173
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-298_Chart_Dialog_Cancel_Back.html
Feature: Chart Dialog Cancel and Back Button Functionality

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Verify Back and Cancel buttons in Chart dialog
    When data is input in several columns and rows
    And the data is selected
    And the 'insert-)Chart' menu is clicked or the Create chart icon on toolbar is clicked
    And a chart type is selected and the next button is clicked
    Then switch to the next tab correctly
    When the Back button is clicked
    Then should go back to the chart type tab correctly
    When the Cancel button is clicked
    Then the dialog should close correctly

