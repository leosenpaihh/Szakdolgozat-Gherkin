# Cluster: 173
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 173
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-298_Chart_Dialog_Cancel_Back.html
Feature: Chart Dialog Cancel and Back Button

  Scenario: Test the cancel and back button can work correctly
    Given Launch application and create a SC document
    And Input some data in several columns and rows
    When Select the data, and click menu 'insert->Chart' or Create chart icon on tool bar
    And Select a chart type and click next button
    Then Switch to next tab correctly
    When Click Back button
    Then Could back to chart type tab correctly
    When Click Cancel button
    Then Dialog closed correctly

