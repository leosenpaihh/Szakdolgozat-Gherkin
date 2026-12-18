# Cluster: 187
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 187
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-666_TOC_-_Type_-_Alphabetical_Index.html
Feature: Alphabetical Index Creation

  Scenario: Create an alphabetical index from document entries
    Given a New a Text Document with some paragraphs inputted
    When the user selects one paragraph and selects menu Insert-Indexes and Tables-Entry
    Then the Index Entry dialog pops up
    When the user selects Alphabetical Index from the Index combo box and inputs an entry text and clicks OK
    Then an entry is inserted
    When the user repeats the previous steps to create several entries for other paragraphs
    Then several entries exist for other paragraphs
    When the user selects menu Insert-Indexes and Tables-Indexes and Tables and the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When the user inputs a title and selects Alphabetical Index from the Type combo box and clicks OK
    Then an Alphabetical Index table is created

