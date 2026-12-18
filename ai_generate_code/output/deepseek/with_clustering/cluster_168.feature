# Cluster: 168
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 168
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-398_Help--Button--SC--Dialog--Validity_00028.html
Feature: Verify Help button for Validity Dialog

Scenario: Verify Help button functionality in Validity Dialog
Given the application is started successfully
When a new Spreadsheet Document is created
Then the document is created
When the user clicks the Data menu and selects Validity
Then the Validity Dialog pops up
When the user clicks the Criteria tab and clicks the Help button
Then the Help of Criteria opens
When the user clicks the Input Help tab and clicks the Help button
Then the Help of Input Help opens
When the user clicks the Error Alert tab and clicks the Help button
Then the Help of Error Alert opens

