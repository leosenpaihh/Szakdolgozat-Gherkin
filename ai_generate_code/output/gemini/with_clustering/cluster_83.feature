# Cluster: 83
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Graphic Bullet Import from MS Word 2003

Background:
Given AOO is launched
And the sample file is opened

Scenario Outline: Verify graphic bullet functionality in document
When I go to <page_number>
Then the graphic bullet display should match MS Office 2003
And I modify the graphic bullet format
Then the bullet should be modified correctly
And I delete a graphic bullet
Then it should be deleted successfully
And I insert text between lines with <bullet_type> graphic bullets
Then a bullet should be added automatically
And I increase and decrease the indent of the bullets multiple times
Then I can increase and decrease the indent correctly
And I undo and redo all previous steps
Then the actions should be undone and redone correctly
And I save the file as <format_one> and reopen it
Then the graphic bullet should be shown correctly
And I save the file as <format_two> and reopen it
Then the graphic bullet should be shown correctly

Examples:
| page_number | bullet_type | format_one | format_two |
| page8 | complex | *.doc | *.odt |
| page6 | indent | *.odt | *.doc |
| page2 | default | *.odt | *.doc |
| page4 | customized | *.odt | *.doc |
| page6 | multilevel | *.odt | *.doc |