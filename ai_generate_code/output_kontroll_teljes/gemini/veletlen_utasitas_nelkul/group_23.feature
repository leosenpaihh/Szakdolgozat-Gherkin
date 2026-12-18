# Csoport: 23
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-1815_Underline_color.html

Feature: AutoText and Document Management

Scenario: Save autotext as ODT
Given I have created a text document
When I open the Auto Text dialog via Edit - Auto Text
And I select an entry and choose Edit
And I add content to the autotext document
And I save the file as an ODT document
Then the file should be saved successfully

Feature: Writer Chart Wall Customization

Scenario: Cancel changes to 2D Chart Wall
Given I have a new text document
And I have inserted a 2D chart
When I open the Chart Wall dialogue
And I change the style, color, width, and transparency settings
And I click the CANCEL button
Then the selected styles should not be applied to the chart
And undo and redo should work correctly

Feature: Spreadsheet Data Subtotals

Background:
Given I have launched the application
And I have created a new spreadsheet document
And I have inserted the following data:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| CS | 10 | 3 | B | Kevin |

Scenario: Calculate subtotals for a column
Given I select the cell range
When I select Data - Subtotals
And I set the Group by column
And I select a column to calculate subtotals for
And I select the Sum function
And I click OK
Then the subtotal results are displayed
And the labels follow the format {value} {Function}

Feature: OOXML Form Support

Scenario: Verify TextFormField compatibility
Given I have the sample document FFCMS2007FFCSW_Comments_Macro.docx
When I open the document in AOO
Then the document should open successfully
And the comments and macros should display and act the same as in MS Word 2007

Feature: Spreadsheet Filtering

Background:
Given I have created a spreadsheet document

Scenario: Apply Standard Filter via Auto Filter
Given I have a column of numbers with a label
And I have selected the data range
When I select Data - Filter - Auto Filter
And I click the icon button and select Standard Filter
And I set the filtering options and click OK
Then the data should be filtered according to the settings

Feature: OOXML Underline Color Support

Scenario: Verify underline color compatibility
Given I have the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx
When I open the document in AOO
Then the document should open successfully
And the character styles should display the same as in MS Word 2007
