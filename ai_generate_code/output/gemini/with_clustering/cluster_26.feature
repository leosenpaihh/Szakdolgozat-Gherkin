# Cluster: 26
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Table of Contents customization

Background:
Given a new text document is created
And three paragraphs are added
And each paragraph is styled with Heading 1, 2, and 3 respectively

Scenario: TOC background color customization
When I open the Indexes and Tables dialog
And I select the Background tab
And I select a color and click OK
Then the TOC is inserted with the selected background color
When I edit the TOC
And I select a different color in the Background tab and click OK
Then the TOC background color is successfully updated

Scenario: TOC entries structure customization
When I open the Indexes and Tables dialog
And I select the Entries tab
And I select Level 1
And I click the T button in Structure and change Fill character to _ and click OK
Then the TOC is inserted with _ as the fill character
When I edit the TOC
And I select the Entries tab
And I apply a different style to the structure buttons and click OK
Then the TOC entries are successfully updated

Scenario: TOC background graphic customization
When I open the Indexes and Tables dialog
And I select the Background tab
And I select Graphic as the background type and click OK
Then the TOC is inserted with the graphic background
When I edit the TOC
And I select the Background tab
And I select the Area option and click OK
Then the background is covered by the stretched graphic
When I edit the TOC
And I select the Background tab
And I select the Position option and choose Left and click OK
Then the TOC background position is successfully updated