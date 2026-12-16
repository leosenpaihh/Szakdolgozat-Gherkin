# Cluster: 28
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Bullets and Numbering Formatting

Background:
Given A new Text Document is created
And Some paragraphs are input into the document

Scenario Outline: Apply styles from Bullets and Numbering dialog
When I move the cursor to a paragraph
And I select menu Format then Bullets and Numbering in the <tab> tab
Then The <style_type> style is applied to the paragraph
When I reopen the Bullets and Numbering dialog
And I select another <style_type> style and click OK
Then The new <style_type> style is applied to the paragraph
When I select multiple paragraphs
And I apply the <style_type> style
Then The <style_type> style is applied to the paragraphs
When I apply a different <style_type> to other paragraphs
Then The <style_type> styles are applied to the paragraphs

Examples:
| tab | style_type |
| Bullets | Bullets |
| Graphics | Graphic |
| Numbering type | Numbering |

Scenario: Apply Outline to paragraph
When I move the cursor in one paragraph
And I select menu Format then Bullets and Numbering in the Outline tab
Then The Outline style is applied to the paragraph
When I move the cursor to the end of the paragraph
And I press Enter
And I press the Tab key
Then Level 2 is created
When I input some text
And I press Enter
And I press the Tab key
Then Level 3 is created
When I do the level creation step several times
Then Sub levels are created
When I select all levels
And I apply another Outline
Then The Outline style is applied to the paragraphs

Scenario: Apply and remove Bullets from toolbar
Given The Context Sensitive bar is shown
When I move the cursor in one paragraph
And I click the Bullets icon from the toolbar
Then The default Bullets style is applied to the paragraph
When I click the Bullets icon from the toolbar again
Then The Bullets style is removed
When I select multiple paragraphs
And I click the Bullets icon from the toolbar
Then The default Bullets style is applied to the paragraphs
When I click the Bullets icon from the toolbar again
Then The default Bullets styles are removed