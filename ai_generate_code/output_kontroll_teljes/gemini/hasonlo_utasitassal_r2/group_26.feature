# Csoport: 26
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents customization

Background:
Given a new text document is created
And 3 paragraphs are input
And Heading 1-3 styles are applied to the paragraphs

Scenario: TOC Background Color
When I navigate to Insert then Indexes and Tables then Indexes and Tables
And I select the Background tab
And I select a color
And I click OK
Then the TOC is inserted
When I edit the TOC
And I select the Background tab
And I select another color
And I click OK
Then the background color is updated successfully

Scenario: TOC Entries Structures
When I navigate to Insert then Indexes and Tables then Indexes and Tables
And I select the Entries tab
And I select Level 1
And I click the T button in Structure
And I change the Fill character to _
And I click OK
Then the TOC is inserted with _ as the tab stop
When I edit the TOC
And I select the Entries tab
And I apply another style to the structure buttons
And I click OK
Then the TOC structure is updated successfully

Scenario: TOC Background Graphic
When I navigate to Insert then Indexes and Tables then Indexes and Tables
And I select the Background tab
And I select Graphic from the Background type
And I click OK
Then the TOC is inserted
When I edit the TOC
And I select the Background tab
And I select the Area option
And I click OK
Then the background is covered by the stretched graphic
When I edit the TOC
And I select the Background tab
And I select the Position option
And I select Left
And I click OK
Then the TOC background position is updated successfully
