# Csoport: 93
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents functionality

Scenario: TOC - Type - Table of Contents
Given I have a new text document
And I input 10 paragraphs and apply Heading 1-10 style to each
When I select Insert -> Indexes and Tables -> Indexes and Tables
Then the Indexes and Tables dialog pops up
And I input a title, select Table of Contents, uncheck Protected against manual changes, and click OK
Then the TOC is inserted with 10 levels and I can modify the text
When I edit the TOC and check Protected against manual changes and set Evaluate to level to 5, and click OK
Then I cannot modify the TOC content

Scenario: TOC - Create from - Index marks
Given I have a new text document
And I input 3 paragraphs and create entries for them via Insert -> Indexes and Tables -> Entries selecting Table of Content and Level
When I select Insert -> Indexes and Tables -> Indexes and Tables -> Index/Table tab
Then the Indexes and Tables dialog pops up
And I uncheck Index marks and click OK
Then the TOC is inserted without the paragraphs
When I edit the TOC and check Index marks and click OK
Then the TOC is inserted with the paragraphs included

Scenario: TOC - Create from - Outline
Given I have a new text document
And I input 3 paragraphs and apply Heading 1-3 style to each
When I select Insert -> Indexes and Tables -> Indexes and Tables -> Index/Table tab
Then the Indexes and Tables dialog pops up
And I uncheck Outline and click OK
Then the TOC is inserted without the paragraphs
When I edit the TOC and check Outline and click OK
Then the TOC is inserted with the paragraphs included
