# Csoport: 23
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-1815_Underline_color.html

Feature: OpenOffice Feature Testing

Scenario: Save autotext as ODT
Given I create a text document
When I select Edit then Auto Text or press Ctrl+F3
And I select an Autotext Entry and click Auto Text then Edit
And I edit the auto text by inserting shape, graphic, or OLE
Then the Save as dialog pops up
When I input a name and select odt type
Then the file is saved successfully

Scenario: Cancel changes in Chart Wall borders
Given I create a new text document
And I insert a 2D chart
When I double click on the chart to trigger the Chart Wall dialogue
And I select a style, color, width, and transparency value
And I click on the CANCEL button
Then the selected styles are not applied to the chart
And undo and redo work correctly

Scenario Outline: Subtotal calculation
Given I have a spreadsheet with data
When I select the cell range
And I click Data then Subtotals
And I select Group by "<group_by>"
And I select Calculate subtotals for "<subtotal_column>"
And I select function "<function>"
And I click OK
Then the subtotal result is displayed correctly
And the labels for each group are formatted as value and function

Examples:
| group_by | subtotal_column | function |
| Level | No. | Sum |

Scenario: Open OOXML Form Text Form Field
Given I have the sample document FFCMS2007FFCSW_Comments_Macro.docx
When I open the document in AOO
Then it opens successfully
And the display and usage of macro comments match MS Word 2007

Scenario: Apply Standard Filter to spreadsheet
Given I have a spreadsheet document
When I input a list of numbers and a label
And I select the data range
And I click Data then Filter then Auto Filter
And I click the icon button and select Standard Filter
And I set the filtering options and click OK
Then data is arrayed as customized sort

Scenario: Verify Underline color OOXML support
Given I have the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx
When I open the document in AOO
Then it opens successfully
And the character styles display the same as in MS Word 2007
