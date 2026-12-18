# Cluster: 160
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 160
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-19_Change_Sheet_Tab_color.html
Feature: Change Sheet Tab color

  Scenario: Change and persist sheet tab color
    Given a New a SpreadSheet Document
    Then SpreadSheet document create successfully
    When Change a sheet tab color
    Then Color change as expect color successfully
    And Copy the color sheet to other Sheet
    Then Copy successfully including the tab color
    And Save the SpreadSheet document
    Then Save successfully
    And Reopen the document, check the sheet color
    Then Save as before save

