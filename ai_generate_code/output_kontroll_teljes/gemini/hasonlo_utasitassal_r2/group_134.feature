# Csoport: 134
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Graphic bullet export compatibility

Background:
Given a new writer document is created
And several paragraphs are created with bullets applied
And paragraphs are set to different levels using the toolbar

Scenario Outline: Manage and export graphic bullets
When I select paragraphs and apply graphic bullets from the Numbering/Bullets menu
And I insert text between two paragraphs with graphic bullets
And I modify a graphic bullet
And I delete a graphic bullet
And I perform undo and redo operations
And I save the document as <Format1>
And I reload the document
And I save the document as <Format2>
And I reload the document
Then the graphic bullets display correctly in both formats
And I can open the document in MS Word 2003 with correct graphic bullet display

Examples:
| Format1 | Format2 |
| .odt    | .doc    |

Scenario: Verify hierarchical bullet navigation
Given I have created 4 levels of graphic bullets in the writer document
When I go to a level 2 paragraph and insert a new paragraph
Then a bullet is added automatically
When I promote the level 2 bullet 2 times
And I demote the level 4 bullet 2 times
Then the level 2 and level 4 graphic bullets are swapped accordingly
