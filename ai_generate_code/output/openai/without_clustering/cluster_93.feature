# Cluster: 93
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
Feature: Table of Contents Management

  Background:
    Given a new text document is created

  Scenario: Inserting a Table of Contents
    When I input 10 paragraphs and apply Heading styles from 1 to 10
    And I select menu Insert > Indexes and Tables > Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When I input a title for the TOC
    And I select Table of Contents from the Type combo box
    And I check off Protected against manual changes
    And I click OK
    Then the TOC is inserted with 10 levels
    And I can modify the text of the TOC

  Scenario: Protecting the Table of Contents from Changes
    When I reopen the Indexes and Tables dialog by editing the TOC
    And I check on Protected against manual changes
    And I set Evaluate to level to 5
    And I click OK
    Then I could not modify the TOC content

# Source: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
Feature: Create Table of Contents from Index Marks

  Background:
    Given a new text document is created

  Scenario: Insert Table of Contents with Index Marks
    When I input 3 paragraphs and create entries for paragraph 1*3 by using Insert -> Indexes and Tables -> Entries
    And I select Table of Content and Level
    Then the Indexes and Tables dialog should pop up
    When I check off Index marks and click OK
    Then the TOC is inserted and paragraph 1*3 are not in the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC and check on Index marks
    And I click OK
    Then the TOC is inserted and paragraph 1*3 are in the TOC

# Source: AOOTest-664_TOC_-_Create_from_-_Outline.html
Feature: Create Table of Contents from Outline

  Background:
    Given a new text document is created

  Scenario: Inserting a Table of Contents
    When I input 3 paragraphs and apply Heading 1 to 3 styles to them
    And I select the menu Insert -> Indexes and Tables -> Indexes and Tables in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I check off Outline and click OK
    Then the TOC is inserted and 3 paragraphs are not in the TOC
    
  Scenario: Updating the Table of Contents
    When I reopen the Indexes and Tables dialog by editing the TOC
    And I check on Outline and click OK
    Then the TOC is inserted and 3 paragraphs are in the TOC

