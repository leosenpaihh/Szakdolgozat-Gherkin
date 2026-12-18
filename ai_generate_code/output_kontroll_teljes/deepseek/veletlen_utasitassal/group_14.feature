# Csoport: 14
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html

Feature: Chart and Document Features in AOO

Scenario: Adjust chart Line type to Smooth lines
  Given I launch AOO and create a spreadsheet document with data
    | Item     | Units | Counts | Total  |
    | Binders  | $3.00 | 38     | $114.00|
    | Desk     | $5.00 | 47     | $235.00|
    | PEN      | $8.00 | 34     | $272.00|
    | Pen Sets | $12.00| 15     | $180.00|
    | Pencils  | $1.00 | 55     | $55.00 |
  And I select a range from the data and create a chart
  And I double-click the chart to enter chart edit mode
  When I click Layout then Chart Type
  Then the Chart Type dialog pops up
  When I check Line in the left panel
  Then Line type is displayed in the right panel
  When I select a Line type in the type list
  Then the chart changes to the selected Line type
  When I check the Smooth lines option and click Properties
  Then the Smooth Lines dialog pops up
  When I check Cubic spline or B-Spline, adjust Resolution and Data points order, and click OK
  Then the Smooth lines properties are saved
  When I click OK, save, close, and re-open the document
  Then the chart setting is not lost

Scenario: Context menu works on Drawing Object in chart
  Given I create a spreadsheet document with data and a chart
  And I add chart title, grid, and data series so all chart elements are enabled
  And I insert a drawing object in the chart area
  When I select the inserted drawing object and right-click
  Then the context menu pops up
  When I select Line
  Then the Line dialog pops up
  When I make changes and click OK
  Then the changes are applied to the shape correctly
  When I right-click the drawing object again and select Area
  Then the Area dialog pops up
  When I make changes and click OK
  Then the changes are applied correctly

Scenario: Import MS Word 2003 document with multilevel graphic bullets
  Given I launch AOO and open the sample file containing multilevel graphic bullets
  Then the sample file opens
  When I go to page 6 and check the multilevel graphic bullet
  Then it should be the same as MS Word 2003
  When I select different level graphic bullets and modify them to another format
  Then the bullets are modified correctly
  When I select different level graphic bullets and delete them
  Then the bullets are deleted successfully
  When I insert text between two lines with different level graphic bullets
  Then bullets are added automatically beyond this text
  When I select different level graphic bullets, increase indent many times, then decrease indent many times
  Then indent is increased and decreased correctly
  When I undo all previous steps and redo all previous steps
  Then undo and redo work correctly
  When I save the sample file as .odt and reopen it with AOO
  Then it opens and all bullets display well
  When I save the sample file as .doc and reopen it with MS Word 2003
  Then it opens and all graphic bullets are shown correctly

Scenario: TOC background with graphic
  Given I create a text document with three paragraphs styled as Heading 1, Heading 2, and Heading 3
  When I open Insert > Indexes and Tables > Indexes and Tables > Background tab
  Then the Indexes and Tables dialog pops up
  When I select Graphic from Background type and confirm
  Then the TOC is inserted
  When I edit the TOC, select Background tab, select Area option, and click OK
  Then the background is covered by the stretched graphic
  When I edit the TOC, select Background tab, select Position option, click a position such as Left, and click OK
  Then the position is applied successfully

Scenario: Connect to existing Spreadsheet database file
  Given I launch AOO and click Database
  When I check Connect to an existing database file, select Spreadsheet in the dropdown, and click Next
  And I browse to the folder containing spreadsheet files and click OK
  And I check SpreadSheet files and click Finish
  And I save it as an odb file
  Then the Tasks zone has Create Table in Design View and Use Wizard to Create Table disabled
  And the Description zone is empty
  And the Tables zone lists all csv tables
  And the Preview zone shows a snapshot of each table when Document is selected
  And the Status bar shows Database type Text, database file path, User none, and IP none

Scenario: OOXML cell style alignment display matches between MS Excel and AOO Calc
  Given I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007
  When I open it in AOO
  Then it opens successfully
  And the alignment attributes display the same between MS Excel and AOO Calc

Scenario: OOXML comments font effect display matches between MS Word and AOO Writer
  Given I open the sample comments document from svn in MS Word 2007
  When I open it in AOO
  Then it opens successfully
  And the font effect of text in comments displays the same between MS Word and AOO Writer

Scenario: Default jumping TOC in Insert Index and Table dialog UI
  Given I create a new text document with two paragraphs
  And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
  When I open Insert > Index and Tables > Indexes and Tables and uncheck the Preview checkbox
  Then the Insert Index/Table dialog pops up
  When I check the Preview checkbox
  Then the preview displays correctly
  When I check Level 2-10
  Then it should be the same as before

Scenario: OOXML Underline Basic Emphasis Animation Effect display matches between MS PowerPoint and AOO Impress
  Given I open the sample document FFCMS2007FFCSD_Animation_40.pptx in MS PowerPoint 2007 and play it
  When I open it in AOO
  Then it opens successfully
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Writer chart title format dialog font
  Given I create a new text document and insert a chart of any type
  When I open Insert > Titles from the main menu
  Then the Titles dialog shows up correctly
  When I input This case in the X axis field and click OK
  Then the dialog closes correctly
  When I right-click the new title and choose Format Title
  Then the X Axis Title dialog shows up correctly
  When I switch to the Font tab, choose Candara, Bold Italic, and size 15
  And I click Reset
  Then all changes from the font selection are discarded
  When I repeat the font selection and click OK
  Then the X Axis Title dialog closes correctly
  When I open Format > Format Selection
  Then the X Axis Title dialog shows up correctly
  When I click Cancel
  Then the X Axis Title dialog closes correctly
