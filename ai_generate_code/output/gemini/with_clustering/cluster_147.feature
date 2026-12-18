# Cluster: 147
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 147
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-7_Insert_new_sheet.html
Feature: Insert a new sheet to a SpreadSheet document

Scenario: Insert a new sheet into a SpreadSheet document
Given a new SpreadSheet
When I insert a sheet with a specific sheet name and sheet position
Then a new sheet is inserted into the SpreadSheet document successfully with the correct sheet name and sheet position
And I save the SpreadSheet document
Then the SpreadSheet document is saved successfully
When I reopen the document I saved
Then the document opens successfully
And the inserted sheet name and sheet position are correct

