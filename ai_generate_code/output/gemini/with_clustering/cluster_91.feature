# Cluster: 91
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Apache OpenOffice List Style Management

Background:
Given I have launched Apache OpenOffice
And I have created a new writer document

Scenario Outline: Modify and apply list styles to paragraph
Given I enable "Styles and Formatting" dialog by pressing "F11"
And I select the "List style" from the tool bar
And I select "<style_name>" style
And I click "modify..." from the context menu to open the "Numbering style" dialog
And I select a different numbering style from the "Numbering" list box
And I click "OK" to close the dialog
And I select some text or paragraphs
And I double click style "<style_name>" to apply the style
When I promote the paragraphs to level <level> by clicking the promote button <clicks> times
Then the modified numbering is applied to the text successfully
And I save the document as an odt file and reopen it
And the document shows the same numbering effect

Examples:
| style_name | level | clicks |
| Numbering list 1 | 1 | 0 |
| List 4 | 7 | 6 |
| List 5 | 9 | 8 |

Scenario: Create and apply a new paragraph style with custom numbering
Given I enable "Styles and Formatting" dialog by pressing "F11"
And I create a new paragraph style named "NEW_Paragraph" in the "Organizer" tab
And I select "NEW_Paragraph" style and click "Modify"
And I switch to the "Outline & Numbering" tab
And I select "Level 1" from the "Outline level" list box
And I select "Numbering 1" from the "Number Style" list box
And I click "OK" button to close the dialog
When I select some paragraphs and apply the "NEW_Paragraph" style
Then the selected paragraphs are set to the default numbering
And I save the document as an odt file and reopen it
And the document shows the same numbering effect