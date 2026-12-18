# Cluster: 93
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
Feature: Table of Contents Type functionality

  Scenario: Verify Table of Contents protection and level evaluation
    Given a new text document is created
    And 10 paragraphs are input with Heading 1 through Heading 10 styles applied to each
    When I select Insert from the menu
    And I select Indexes and Tables
    And I select Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When I input a title for the TOC
    And I select Table of Contents from the Type combo box
    And I check Protected against manual changes
    And I click OK
    Then a TOC is inserted with 10 levels
    And I can modify the text of the TOC
    When I reopen the Indexes and Tables dialog by editing the TOC
    And I check Protected against manual changes
    And I set Evaluate to level to 5
    And I click OK
    Then I cannot modify the TOC content

# Source: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
Feature: Create Table of Contents from Index marks

  Scenario: Create and update Table of Contents using Index marks
    Given a new text document is created
    And 3 paragraphs are input
    And entries for paragraph 1 through 3 are created using Insert, Indexes and Tables, Entries
    And Table of Content and Level are selected
    When the user opens the Indexes and Tables dialog via the Insert menu
    And the user selects the Index/Table tab
    And the user unchecks Index marks
    And the user clicks OK
    Then the TOC is inserted
    But paragraph 1 through 3 are not in the TOC
    When the user edits the TOC to reopen the Indexes and Tables dialog
    And the user checks on Index marks
    And the user clicks OK
    Then the TOC is inserted
    And paragraph 1 through 3 are in the TOC

# Source: AOOTest-664_TOC_-_Create_from_-_Outline.html
Feature: Create Table of Contents from Outline

  Scenario: Create a Table of Contents from Outline in a Text Document
    Given a new text document is open
    When I input 3 paragraphs
    And I apply Heading 1, Heading 2, and Heading 3 styles to each paragraph respectively
    And I navigate to the menu Insert, Indexes and Tables, Indexes and Tables
    And I select the Index/Table tab
    And I check off the Outline option
    And I click OK
    Then the Table of Contents is inserted
    And the 3 paragraphs are not included in the Table of Contents
    When I edit the Table of Contents to reopen the Indexes and Tables dialog
    And I check on the Outline option
    And I click OK
    Then the Table of Contents is updated
    And the 3 paragraphs are included in the Table of Contents

