# Csoport: 67
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html

Feature: Table of Contents Index Marks

Scenario: Create TOC from Index Marks
Given I have a new text document
When I input 3 paragraphs
And I create entries for paragraphs 1 to 3 by selecting Insert then Indexes and Tables then Entries
And I select Table of Content and Level
And I open the Indexes and Tables dialog
And I deselect Index marks and click OK
Then the TOC is inserted without the paragraphs 1 to 3
When I reopen the Indexes and Tables dialog by editing the TOC
And I select Index marks and click OK
Then the TOC is updated to include paragraphs 1 to 3

Feature: OOXML Animation Support

Scenario: Fly In From Bottom-Right Entrance Effect
Given I have the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx
When I open the document in AOO
Then the document should open successfully
When I play the presentation
Then the animation effect should display the same as in MS PowerPoint
