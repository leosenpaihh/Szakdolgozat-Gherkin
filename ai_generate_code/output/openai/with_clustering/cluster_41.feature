# Cluster: 41
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 41
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-321_Verify_function_and_Check_menu_Auto_Fill_-_Advance_Filter.html
Feature: Verify function and check menu Auto Fill - Advance Filter

  Background:
    Given a user has created an empty spreadsheet document

  Scenario: Verify Auto Fill functionality with data
    When the user inputs the following data into range A1:C24
      | Column 1 | Column 2 |
      | Month    | Sales    |
      | Jan      | 1200     |
      | Jan      | 1500     |
      | Jan      | 1800     |
      | Jan      | 1600     |
      | Jan      | 1200     |
      | Jan      | 1500     |
      | Feb      | 1800     |
      | Feb      | 1300     |
    Then the spreadsheet should be successfully created

