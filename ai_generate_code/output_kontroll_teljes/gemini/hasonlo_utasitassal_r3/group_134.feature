# Csoport: 134
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html

Feature: Graphic bullet export compatibility

Background:
Given a new writer document is created
And several paragraphs are created with bullets applied
And paragraphs are promoted to different levels

Scenario Outline: Manage and export graphic bullets
When I apply <bullet_action> to paragraphs at different levels
Then the document should reflect the changes correctly
And I save the document as <format_1> and reload it
And I save the document as <format_2> and reload it
And the document is opened in MS Word 2003 with graphic bullets displayed correctly

Examples:
| bullet_action | format_1 | format_2 |
| graphic bullets with various levels | .odt | .doc |
| default graphic bullets | .odt | .doc |

Scenario: Perform edit operations on graphic bullets
Given the document contains paragraphs with graphic bullets
When I insert text between two paragraphs
And I modify a graphic bullet format
And I delete a graphic bullet
And I perform undo and redo operations
Then all operations are completed successfully
