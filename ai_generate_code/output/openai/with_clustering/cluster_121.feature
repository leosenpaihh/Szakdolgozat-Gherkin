# Cluster: 121
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 121
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-99_Table-Table_Style.html
Feature: Importing table styles from MS 2007 Word document

  Background:
    Given Launch Aoo

  Scenario: Verify table cell background color and font color
    When Open one of the test files in the attachment
    Then Aoo can be opened successfully
    And Check the tables in the test file, focus on table cell background color and font color
    Then The table cell background color and font color should match the screenshot, which is captured in MS Word

