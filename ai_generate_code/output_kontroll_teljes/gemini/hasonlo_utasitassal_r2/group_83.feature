# Csoport: 83
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: Import and manage MS Word 2003 graphic bullets in AOO

Background:
Given AOO is launched
And the sample file is opened

Scenario Outline: Manage graphic bullets in imported document
Given the document contains <bullet_type> on <page_number>
Then the graphic bullet should be identical to MS Word 2003
When I select the graphic bullet and modify it to another format
Then the bullet should be modified correctly
When I select the graphic bullet and delete it
Then it should be deleted successfully
When I insert text between two lines with these graphic bullets
Then the bullet should be added automatically
When I increase and decrease the indent of the bullets multiple times
Then the indent should change correctly
When I perform an undo and redo of all previous steps
Then the actions should be reverted and reapplied correctly
When I save the file as <save_format> and reopen it
Then the graphic bullet should be shown correctly

Examples:
| bullet_type | page_number | save_format |
| complex | page8 | *.doc |
| complex | page8 | *.odt |
| indent | page6 | *.odt |
| indent | page6 | *.doc |
| default | page2 | *.odt |
| default | page2 | *.doc |
| customized | page4 | *.odt |
| customized | page4 | *.doc |
| multilevel | page6 | *.odt |
| multilevel | page6 | *.doc |
