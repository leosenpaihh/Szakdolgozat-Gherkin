# Csoport: 26
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents management

Scenario: AOOTest-660 TOC Background Color
Given a new text document with 3 paragraphs styled as Heading 1, 2, and 3
When I select Insert, Indexes and Tables, Indexes and Tables, Background tab
And I select a color and click OK
Then a TOC is inserted with the selected background color
When I edit the TOC, select the Background tab, select another color, and click OK
Then the TOC background color is updated successfully

Scenario: AOOTest-665 TOC Entries Structures
Given a new text document with 3 paragraphs styled as Heading 1, 2, and 3
When I select Insert, Indexes and Tables, Indexes and Tables, Entries tab, select Level 1
And I click the T button in Structure, change Fill character to _, and click OK
Then a TOC is inserted with the tab stop set to _
When I edit the TOC, select the Entries tab, apply another style to the buttons of structures, and click OK
Then the TOC entries structure is updated successfully

Scenario: AOOTest-661 TOC Background Graphic
Given a new text document with 3 paragraphs styled as Heading 1, 2, and 3
When I select Insert, Indexes and Tables, Indexes and Tables, Background tab
And I select Graphic from the Background type and click OK
Then a TOC is inserted
When I edit the TOC, select the Background tab, select the Area option, and click OK
Then the background is covered by the stretched graphic
When I edit the TOC, select the Background tab, select the Position option, click Left, and click OK
Then the background graphic position is updated successfully
