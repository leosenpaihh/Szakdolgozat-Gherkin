# Csoport: 83
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html

Feature: Import and manipulation of MS Word 2003 graphic bullets in AOO

Background:
Given AOO is launched and the sample file is opened

Scenario Outline: Manage graphic bullets in imported document
When the user goes to <page_number> to verify the <bullet_type> graphic bullet
Then the bullet style should match MS Word 2003
And the user modifies the graphic bullet to another format
Then the bullet is modified correctly
And the user deletes a graphic bullet
Then the bullet is deleted successfully
And the user inserts text between two lines of graphic bullets
Then a new bullet is added automatically
And the user increases and decreases indent multiple times
Then the indent is adjusted correctly
And the user performs undo and redo on previous steps
Then the actions are undone and redone correctly
And the user saves the file as <save_format> and reopens it
Then the graphic bullets are displayed correctly

Examples:
| page_number | bullet_type | save_format |
| page8 | complex | *.doc |
| page8 | complex | *.odt |
| page6 | indent | *.odt |
| page6 | indent | *.doc |
| page2 | default | *.odt |
| page2 | default | *.doc |
| page4 | customized | *.odt |
| page4 | customized | *.doc |
| page6 | multilevel | *.odt |
| page6 | multilevel | *.doc |
