# Cluster: 187
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 187
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-666_TOC_-_Type_-_Alphabetical_Index.html
Feature: Creating an Alphabetical Index in a Text Document

Background:
  Given a new text document

Scenario: Insert and create an Alphabetical Index
  When I input some paragraphs into the document
  And I select one paragraph
  And I select the menu Insert -> Indexes and Tables -> Entry
  Then the Index Entry dialog pops up
  When I select Alphabetical Index from the Index combo box
  And I input an entry text
  And I click OK
  Then an entry is inserted
  When I redo the previous steps to create several entries for other paragraphs
  When I select the menu Insert -> Indexes and Tables -> Indexes and Tables...
  Then the Indexes and Tables dialog pops up
  When I input a title
  And I select Alphabetical Index from the Type combo box
  And I click OK
  Then the Alphabetical Index table is created

