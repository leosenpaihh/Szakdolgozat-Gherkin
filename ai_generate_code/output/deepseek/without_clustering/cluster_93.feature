# Cluster: 93
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
Feature: TOC Type Table of Contents

  Scenario Outline: Insert Table of Contents and protect against manual changes
    Given a new Text Document
    When I input <paragraphs> paragraphs and apply <style> style to each paragraph
    And I select menu Insert-Indexes and Tables-Indexes and Tables
    Then Indexes and Tables dialog pops up
    When I input a title for the TOC and select <type> from Type combo box
    And I check off Protected against manual changes
    And I click OK
    Then TOC is inserted with <levels> levels and you can modify the text of the TOC
    When I reopen Indexes and Tables dialog by editing the TOC
    And I check on Protected against manual changes
    And I set Evaluate to level to <evaluateLevel>
    And I click OK
    Then You could not modify the TOC content

    Examples:
      | paragraphs | style   | type             | levels | evaluateLevel |
      | 10         | Heading | Table of Contents | 10     | 5             |

# Source: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
Feature: Create Table of Contents from Index marks

  Scenario: Toggle Index marks option when creating a Table of Contents
    Given a new Text Document is open
    And 3 paragraphs have been entered with entries created for paragraph 1 to 3 using Insert - Indexes and Tables - Entries, with Table of Content and Level selected
    When the user selects menu Insert - Indexes and Tables - Indexes and Tables - Index/Table tab
    Then the Indexes and Tables dialog pops up
    When the user unchecks Index marks and clicks OK
    Then the TOC is inserted and paragraph 1 to 3 are not in the TOC
    When the user reopens the Indexes and Tables dialog by editing the TOC, checks Index marks, and clicks OK
    Then the TOC is inserted and paragraph 1 to 3 are in the TOC

# Source: AOOTest-664_TOC_-_Create_from_-_Outline.html
Feature: AOOTest-664 TOC - Create from - Outline

  Scenario: Create TOC from outline and update it to include outline paragraphs
    Given a New a Text Document is open
    When the user inputs 3 paragraphs and applies Heading 1-3 style to each paragraph
    And the user selects menu Insert->Indexes and Tables->Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When the user checks off Outline and clicks OK
    Then a TOC is inserted and the 3 paragraphs are not in the TOC
    When the user reopens the Indexes and Tables dialog by editing the TOC and checks on Outline and clicks OK
    Then a TOC is inserted and the 3 paragraphs are in the TOC

