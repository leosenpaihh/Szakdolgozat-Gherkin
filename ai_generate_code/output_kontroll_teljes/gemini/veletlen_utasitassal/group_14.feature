# Csoport: 14
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html

Feature: Apache OpenOffice Chart, Document, and Compatibility Testing

Scenario: Adjust chart line smooth lines
Given a spreadsheet document with sample item data
When I insert a chart based on the data
And I open the Chart Type dialog
And I select the "Line" type and "Smooth lines" option
And I configure the "Smooth lines" properties with "Cubic spline" or "B-Spline"
Then the chart properties are saved correctly after reopening the document

Scenario Outline: Context menu operations for drawing objects in charts
Given a chart created in a spreadsheet with a drawing object
When I select the drawing object and right-click
And I select "<menu_item>"
And I modify settings in the resulting dialog
Then the changes are applied to the shape correctly

Examples:
| menu_item |
| Line      |
| Area      |

Scenario: Multilevel graphic bullet import and editing
Given a document containing multilevel graphic bullets
When I modify the format of different level bullets
And I delete bullets
And I insert text between lines with bullets
And I perform indent adjustments
And I undo and redo these actions
Then the bullets are handled correctly and preserved after saving in ODT and DOC formats

Scenario Outline: TOC background customization
Given a text document with headings styled as Heading 1-3
When I access the Indexes and Tables dialog Background tab
And I set the background type to "Graphic"
And I edit the TOC Background settings using "<setting_option>"
Then the background is updated according to the selection

Examples:
| setting_option |
| Area           |
| Position       |

Scenario: Database connectivity for spreadsheet files
Given the JRE is installed
When I launch the Database Wizard and connect to an existing spreadsheet
And I save the result as an ODB file
Then the Tables zone lists the CSV tables
And the Preview zone displays table snapshots
And the status bar displays correct database metadata

Scenario Outline: Compatibility check for document features
Given a sample document "<file_type>" from the test suite
When I open the file in AOO
Then the display matches the original Microsoft Office application

Examples:
| file_type           |
| Spreadsheet Align   |
| Word Comments Font  |
| PowerPoint Animation |

Scenario: TOC preview functionality
Given a document with two paragraphs assigned to Heading 1 and Heading 2
When I open the Insert Index/Table dialog
And I toggle the Preview check box
Then the preview updates to reflect the heading levels correctly

Scenario: Format chart title font properties
Given a chart in a text document
When I set a title for the X axis
And I access the Format Title dialog and switch to the Font tab
And I modify font settings and press Reset
Then the changes are discarded
When I re-apply the font settings and click OK
Then the format is applied to the title successfully
