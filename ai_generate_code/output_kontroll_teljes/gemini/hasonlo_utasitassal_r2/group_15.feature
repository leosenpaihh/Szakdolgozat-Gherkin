# Csoport: 15
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html

Feature: Export Symphony documents with graphic bullets to MS Word 2003

Background:
Given the user has opened a document with graphic bullets in Symphony

Scenario Outline: Manage and export graphic bullets
When the user performs <action>
Then the document <expected_result>
And the user can undo and redo the action successfully
And the user saves the file as .doc format
And the user reopens the file in <application_1> and sees graphic bullets display correctly
And the user reopens the file in <application_2> and sees graphic bullets display correctly

Examples:
| action | expected_result | application_1 | application_2 |
| insert text between bullets with customized graphic bullets | inserts bullet automatically | MS office 2003 | Symphony |
| modify customized graphic bullet format | modifies successfully | MS office 2003 | Symphony |
| delete customized graphic bullet | deletes successfully | MS office 2003 | Symphony |
| insert text with increase indent 22 times | inserts bullet automatically | Symphony | MS word 2003 |
| modify graphic bullet with increase indent 2 times | modifies successfully | Symphony | MS word 2003 |
| delete graphic bullet with increase indent 1 time | deletes successfully | Symphony | MS word 2003 |
| insert text between different level graphic bullets | inserts bullet automatically | AOO | MS word 2003 |
| modify different level graphic bullet | modifies successfully | AOO | MS word 2003 |
| delete different level graphic bullet | deletes successfully | AOO | MS word 2003 |
