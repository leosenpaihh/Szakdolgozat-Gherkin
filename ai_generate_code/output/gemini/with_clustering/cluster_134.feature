# Cluster: 134
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Export graphic bullets to MS Word 2003 format

Background:
Given a new writer document is created
And several paragraphs are created with bullets applied from the toolbar
And the paragraphs are set to different levels using the promote tool

Scenario Outline: Manage and export graphic bullets
When I apply <bullet_type> graphic bullets to paragraphs at different levels
And I insert a new paragraph between two paragraphs with graphic bullets
And I modify the graphic bullet format
And I delete a graphic bullet
And I perform promote or demote actions on the bullets
And I undo and redo all previous steps
And I save the file to "odt" format and reload it
And I save the file to "doc" format and reload it
Then the document should be successfully opened in MS Word 2003
And all graphic bullets should display correctly

Examples:
| bullet_type |
| different   |
| default     |