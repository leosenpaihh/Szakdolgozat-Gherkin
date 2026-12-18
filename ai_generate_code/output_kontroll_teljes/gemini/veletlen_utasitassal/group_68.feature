# Csoport: 68
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html
# Teszt: AOOTest-176_PureText-Spacing.html

Feature: Apache OpenOffice Functionality Testing

Scenario: Verify list style export and import for added paragraph style
Given I launch Apache OpenOffice and create a new writer document
When I input text and open the Styles and Formatting dialog
And I select List style and modify List 5 numbering style
And I apply List 5 style to paragraphs and promote them to level 9
And I save the document to odt and reopen it
Then the numbering effects remain consistent

Scenario Outline: Adjust chart type to Area
Given I launch the application and create a spreadsheet document with sample data
When I insert a chart based on the data range
And I enter chart edit mode
And I select Chart Type and set it to Area type <type>
And I toggle the 3D Look option
And I click OK
Then the chart formatting is preserved after saving and reopening the document

Examples:
| type |
| Area |

Scenario Outline: Test text spacing configurations
Given I open AOO and create a new writer document
When I set text spacing to <spacing>
And I save the document to <format>
And I close and reopen the document
Then the spacing settings are correctly preserved

Examples:
| spacing   | format |
| condensed | odt    |
| expanded  | odt    |
| normal    | odt    |
| condensed | doc    |
| expanded  | doc    |
| normal    | doc    |
