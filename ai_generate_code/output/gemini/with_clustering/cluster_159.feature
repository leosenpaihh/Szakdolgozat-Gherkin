# Cluster: 159
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 159
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-658_Default_jumping_TOC--Open_TOC_created_by_MS_Word.html
Feature: Open TOC created by MS Word

Scenario: Verify default jumping TOC functionality for MS Word files
Given a sample file with a Table of Contents created by MS Word
When I open the file in AOO
Then the file should be opened correctly
And the Table of Contents items should not have an underline
When I modify the structure of the Table of Contents
And I update the Table of Contents
Then the update should be performed correctly
When I save the file as an ODT file
And I reopen the saved ODT file
Then the file should be saved and reopened correctly

