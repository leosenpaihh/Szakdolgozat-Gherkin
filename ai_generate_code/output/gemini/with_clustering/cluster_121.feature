# Cluster: 121
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 121
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-99_Table-Table_Style.html
Feature: Import table styles from MS Word 2007 documents

  Scenario: Verify table cell background color and font color in imported document
    Given Aoo is launched successfully
    When I open the test file from the attachment
    Then the table cell background color should match the MS Word source
    And the table cell font color should match the MS Word source

