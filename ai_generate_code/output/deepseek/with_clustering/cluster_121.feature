# Cluster: 121
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 121
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-99_Table-Table_Style.html
Feature: Test importing table styles from MS 2007 Word document.

  Focus: table cell background color and font color.

  Scenario: Import table styles from MS 2007 Word document
    Given Launch Aoo
    Then Aoo can be opened successfully
    When Open one of the test files in the attachment
    Then File can be opened successfully
    When Check the tables in the test file, focus on table cell background color and font color
    Then The table cell background color and font color should match the screenshot, which is captured in MS Word

