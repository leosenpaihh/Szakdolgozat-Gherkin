# Cluster: 147
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 147
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-7_Insert_new_sheet.html
Feature: Insert a new sheet to a SpreadSheet document

  Background:
    Given I have a SpreadSheet document

  Scenario: Create a new SpreadSheet
    When I create a new SpreadSheet
    Then a new SpreadSheet is created successfully

  Scenario: Insert a Sheet with Sheet name and Sheet position
    When I insert a Sheet with a specific Sheet name and Sheet position
    Then a new sheet is inserted into the SpreadSheet document successfully 
    And the sheet name and position are correct

  Scenario: Save the SpreadSheet document
    When I save the SpreadSheet document
    Then the SpreadSheet document is saved successfully

  Scenario: Reopen the document and check the insert Sheet
    When I reopen the document I saved in the previous step
    Then the document opens successfully
    And the inserted sheet name is saved with the correct sheet name and position

