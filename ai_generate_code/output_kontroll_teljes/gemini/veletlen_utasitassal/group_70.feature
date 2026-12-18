# Csoport: 70
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html

Feature: Chart Creation and Animation Emphasis Support

Background:
Given the application is launched

Scenario: Create and modify a column chart in SC
Given a new SC document is created
And some data is input into several columns and rows
When the data is selected and a chart is inserted via Insert menu
Then a default Normal Column chart is created
When the chart is double-clicked to enter edit mode
Then the chart is in edit mode
When the chart type is changed to Percent Stacked
Then the chart type is updated
When the Chart Type dialog is configured with 3D Look and Shape "<Shape>"
Then the chart reflects the Simple "<Shape>" configuration

Examples:
| Shape |
| Box |
| Cylinder |
| Cone |
| Pyramid |

Scenario: Verify MS PowerPoint Animation Emphasis support in AOO
Given a sample document FFCMS2007FFCSD_Animation_10.pptx is opened in AOO
Then the document is opened successfully
When the presentation is played via the main menu
Then the displayed animation effect matches the one in MS PowerPoint 2007
