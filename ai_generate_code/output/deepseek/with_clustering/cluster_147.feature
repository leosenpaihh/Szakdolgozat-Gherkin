# Cluster: 147
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 147
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-7_Insert_new_sheet.html
Feature: Insert a new sheet to a SpreadSheet document

  Scenario: Insert a new sheet and verify it persists after saving and reopening
    Given a new SpreadSheet is created
    And the new SpreadSheet is created successfully
    When a Sheet is inserted with a specified Sheet name and Sheet position
    Then the new sheet is inserted into the SpreadSheet document successfully with the correct Sheet name and Sheet position
    When the SpreadSheet document is saved
    Then the SpreadSheet document is saved successfully
    When the saved document is reopened
    Then the document opens successfully
    And the inserted sheet name is saved with the correct sheet name and sheet position

