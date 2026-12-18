# Cluster: 160
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 160
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-19_Change_Sheet_Tab_color.html
Feature: Change Sheet Tab Color

  Background:
    Given New a SpreadSheet Document

  Scenario: Change sheet tab color
    When Change a sheet tab color
    Then Color change as expect color successfully

  Scenario: Copy the color sheet to another Sheet
    When Copy the color sheet to other Sheet
    Then Copy successfully including the tab color

  Scenario: Save the SpreadSheet document
    When Save the SpreadSheet document
    Then Save successfully

  Scenario: Reopen the document and check the sheet color
    When Reopen the document, check the sheet color
    Then Save as before save

