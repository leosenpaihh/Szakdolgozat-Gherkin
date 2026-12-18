# Csoport: 60
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Area Tab Functionality

Background:
Given I have opened a new Text Document
And I have inserted a 2D Chart object
And I have opened the Chart Wall dialogue by double clicking on the chart

Scenario Outline: Manage Chart Wall Area properties
When I set the Fill to "<fill_type>" and select "<selection>"
And I click the "<action>" button
Then the Fill property should be "<result>"
And undo and redo operations should function correctly
And I reopen the Chart Wall dialogue and select a different "<new_selection>"
Then the chart wall should update to the new selection

Examples:
| fill_type | selection | action | result | new_selection |
| Color | Blue | OK | Applied | Red |
| Gradient | Linear | OK | Applied | Radial |
| Hatching | Cross | OK | Applied | Parallel |
| Bitmap | Bitmap1 | OK | Applied | Bitmap2 |

Scenario Outline: Cancel Chart Wall Area changes
When I set the Fill to "<fill_type>" and select "<selection>"
And I click the "Cancel" button
Then the Fill property should NOT be applied
And undo and redo operations should function correctly

Examples:
| fill_type | selection |
| Color | Blue |
| Gradient | Linear |
| Hatching | Cross |
| Bitmap | Bitmap1 |

Scenario: Reset Bitmap properties
Given I have set the Fill to "Bitmap" and selected a bitmap
When I change the properties of the bitmap
And I hit the reset button
Then the bitmap should be restored to the initial one
