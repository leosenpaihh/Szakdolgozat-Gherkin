# Cluster: 187
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 187
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-666_TOC_-_Type_-_Alphabetical_Index.html
Feature: Alphabetical Index Creation

  Scenario: Create an alphabetical index in a text document
    Given a new text document with several paragraphs
    When I select a paragraph
    And I choose Insert -> Indexes and Tables -> Entry
    Then the Index Entry dialog pops up
    When I select Alphabetical Index from the Index combo box
    And I input an entry text
    And I click OK
    Then an entry is inserted
    When I repeat the entry insertion for other paragraphs
    And I select Insert -> Indexes and Tables -> Indexes and Tables
    And I go to the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title
    And I select Alphabetical Index from the Type combo box
    And I click OK
    Then an Alphabetical Index table is created

