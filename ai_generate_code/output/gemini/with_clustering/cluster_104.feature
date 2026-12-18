# Cluster: 104
# AI: GEMINI
# Tesztesetek száma: 5

Feature: List Style Paragraph Style Integration

Background:
Given I have launched Apache OpenOffice and created a new writer document

Scenario Outline: Import and export paragraph styles within list styles
When I input some text and press F11 to enable the styles list dialog
And I select Numbering style in the style type list box
And I select the "<list_style>" style
And I click Modify and select Heading 1 as the paragraph style
And I click OK to close the dialog
And I switch to paragraph style in the style type box and apply Heading 1 to the text
And I save the document as an odt file and reopen it
Then the text in the document should maintain the Heading 1 style

Examples:
| list_style       |
| Bullet 2         |
| Bullet 3         |
| Bullet 1         |
| Numbering list 2 |