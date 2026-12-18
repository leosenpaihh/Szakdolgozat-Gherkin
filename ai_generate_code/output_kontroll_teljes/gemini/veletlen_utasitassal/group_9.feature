# Csoport: 9
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1935_Animation-Extrance-Appear_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html

Feature: Excel Wildcard Support
Scenario: Verify Excel wildcard COUNTIF functionality
Given AOO is launched
When I open the excel sample file 'wildcard_countif.xls'
Then formulas with wildcard '*', '?', and '~' should work correctly
When I edit and save as an Excel file then open in Excel
Then the operation should be successful
When I open the excel file in AOO and save as ODS then load in symphony
Then it should not be supported
When I open the ods file in AOO and save as Excel then load in excel
Then the file should be saved and loaded without changes

Feature: AutoText Button Context Menu
Scenario: Verify AutoText button context menu functionality
Given I create a new SW document
When I open the Edit Auto Text dialog
And I select a Category in the list and click the Auto Text button
Then the context menu should appear
When I select an Auto Text entry in the list and click the Auto Text button
Then the context menu should appear
When I switch between Category and Auto Text entry
Then the context menu should be updated correctly

Feature: Graphic Bullet Export
Scenario: Verify graphic bullet export to MS Word format
Given I create a new writer document with at least 4 levels of paragraphs
And I apply bullets and promote them to different levels
When I change default bullets to different graphic bullets for paragraphs at different levels
Then graphic bullets should be applied correctly
When I insert a new paragraph between two paragraphs with level 2 graphic bullets
Then a bullet should be added automatically
When I modify a level 3 graphic bullet
Then it should be modified successfully
When I delete a level 4 graphic bullet
Then it should be deleted successfully
When I promote/demote levels
Then graphic bullets should update accordingly
When I undo and redo all steps
Then undo and redo should function correctly
When I save to .odt and .doc formats
Then the graphic bullets should display correctly in MS Word 2003

Feature: Text Font Size
Scenario: Verify font size persistence
Given I have opened AOO
When I create a new writer document
And I input text and set the font size
And I save as odt and reopen
Then the font size should be the same as set
When I save as doc and reopen
Then the font size should be the same as set
And I close AOO

Feature: Sort Options
Scenario Outline: Verify case sensitive sorting
Given I launch the application and create a spreadsheet document
When I input words with upper and lower case letters
And I open the Sort dialog
And I select 'Sort by' item and choose '<order>'
Then the data should be sorted case sensitively
When I undo and redo several times
Then it should work correctly
When I save, close, and reopen the document
Then the sort data should be preserved

Examples:
| order     |
| Ascending |

Feature: Animation Support
Scenario Outline: Verify OOXML animation support
Given I have the sample document "<filename>"
When I open the document in AOO
And I play the animation
Then it should display the same as in MS PowerPoint

Examples:
| filename                             |
| FFCMS2007FFCSD_Animation_GrowShrink0120.pptx |
| FFCMS2007FFCSD_Animation_Appear0010.pptx     |

Feature: Spreadsheet Sorting
Scenario: Verify sorting criteria for large datasets
Given I launch the application and create a spreadsheet document
When I input data and open the Sort dialog
And I select a Sort by item and set to Ascending
Then the data should be sorted ascending
When I undo and redo several times
Then it should work correctly
When I save and close the document
And I re-open the document and open the Sort dialog
And I set a Then by item to Descending
Then the data should be sorted by the first item ascending then the second item descending
When I open the Sort dialog again
And I set a third item to Descending
Then the data should be sorted by all three criteria correctly
When I undo and redo
Then it should work correctly
And I save and reopen the document
Then the sort should be preserved
