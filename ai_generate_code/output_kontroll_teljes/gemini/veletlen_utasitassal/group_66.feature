# Csoport: 66
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Graphic bullets and Table of Contents handling in Apache OpenOffice

Background:
Given AOO is launched

Scenario: Import and modify graphic bullets from MS Word 2003 documents
Given the user has opened the document "AOOTest-244_Graphic_Bullet-complext.html"
Then the file should open correctly
When the user navigates to page 8 and checks the complex graphic bullet
Then it should match the MS 2003 office display
When the user modifies the graphic bullet format
Then the bullet should be modified correctly
When the user deletes a graphic bullet
Then the deletion should be successful
When the user inserts text between two lines with different graphic bullets
Then the bullet should be added automatically
When the user increases and decreases the indent of complex bullets multiple times
Then the indent should be adjusted correctly
When the user performs undo and redo on all previous actions
Then the undo and redo should function correctly
When the user saves the file as "*.doc" and reopens it with AOO
Then the file should open with all graphic bullets displayed correctly
When the user saves the file as "*.odt" and reopens it with AOO
Then the file should open with all graphic bullets displayed correctly

Scenario: Create and manage Table of Contents from Outline
Given a new text document is created
When the user inputs 3 paragraphs and applies Heading 1, 2, and 3 styles to them respectively
And the user navigates to Insert, Indexes and Tables, Indexes and Tables
Then the Indexes and Tables dialog should appear
When the user unchecks Outline and clicks OK
Then a TOC should be inserted without the 3 paragraphs
When the user edits the TOC to open the Indexes and Tables dialog
And the user checks Outline and clicks OK
Then the TOC should be inserted containing the 3 paragraphs
