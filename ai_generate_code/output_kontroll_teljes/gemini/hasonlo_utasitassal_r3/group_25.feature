# Csoport: 25
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Configuration

Background:
Given a new Text Document
And a 2D chart is inserted into the document
And the Chart Wall dialogue is opened

Scenario Outline: Configure Chart Wall Transparency properties and finalize
When I select <fill_type> in the Area tab
And I navigate to the Transparency tab
And I select the <transparency_mode> mode
And I adjust the transparency settings to <value>
And I set the gradient properties as CenterX <cx>, CenterY <cy>, Angle <angle>, Border <border>, StartValue <start>, EndValue <end>
And I click the <action> button
Then the changes are <result>
And undo and redo functionality works correctly

Examples:
| fill_type | transparency_mode | value | cx | cy | angle | border | start | end | action | result |
| Color | No transparency | 0% | 50% | 50% | 0 | 0 | 0% | 100% | OK | applied |
| Gradient | Transparency | 50% | 50% | 50% | 45 | 10 | 10% | 90% | OK | applied |
| Hatching | Transparency | 100% | 50% | 50% | 90 | 20 | 20% | 80% | OK | applied |
| Bitmap | No transparency | 0% | 50% | 50% | 0 | 0 | 0% | 100% | CANCEL | not applied |
