# Csoport: 14
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html

Feature: Adjust Chart and Modify Titles

Background:
  Given a new document is launched

Scenario: Adjust chart type to Line with smooth lines
  Given I create a document and input data
  When I select a range from the data and click Insert -> Chart
  And I click the Finish button
  Then a chart is created on the selected range
  When I double-click the chart to enter edit mode
  And I click Layout -> Chart Type
  Then the Chart Type dialog pops up
  When I check 'Line' in the left panel
  Then Line type is displayed in the right panel
  When I select one type from the type list
  Then the chart changes to the selected Line type
  When I check the option 'Smooth lines' and click the Properties button
  Then the Smooth Lines dialog pops up
  When I check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
  Then Smooth lines properties are saved
  When I click OK
  And I save and close the document then re-open it
  Then the chart setting is not lost

Scenario: Test context menu with Drawing Object
  Given I create a new document, input some data, and create a chart
  When I add chart title, grid, data series, etc.
  And I insert a drawing object in the chart area
  Then it is inserted correctly
  When I select the drawing object and right-click
  Then a context menu pops up
  When I select Line 
  Then the Line dialog pops up
  When I make some changes and click OK
  Then changes are applied to the shape correctly
  When I repeat the right-click step and select Area
  Then the Area dialog pops up
  When I make some changes and click OK
  Then changes are applied correctly

Scenario: Import MS Word 2003 document with graphic bullets
  Given I launch AOO and open the sample file
  Then it can open the sample file
  When I check the multilevel graphic bullet on page 6
  Then it should be the same as MS 2003 office
  When I select a different level graphic bullet and modify it
  Then the bullet will be modified correctly
  When I select a different level graphic bullet and delete it
  Then it can delete successfully
  When I insert some text between lines with different level graphic bullets
  Then the bullet will be added automatically
  When I select some different level graphic bullets and increase indent multiple times
  Then it can increase/decrease indent correctly
  When I undo all previous steps and then redo all previous steps
  Then redo/undo is correct
  When I save the sample file as *.odt and reopen it with AOO
  Then it can open and all bullets display well
  When I save the sample file as *.doc and reopen it with MS Word 2003
  Then it can open and all graphic bullets are shown correctly

Scenario: Create and modify TOC with graphic background
  Given I create a new text document, input 3 paragraphs, and apply Heading styles
  When I select menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
  Then the Indexes and Tables dialog pops up
  When I select Graphic from Background type
  Then the TOC is inserted
  When I edit the TOC, select Background tab, select Area option, and click OK
  Then the background is covered by the stretched graphic
  When I edit the TOC, select Background tab, select Position option, click a position, and click OK
  Then it is successful

Scenario: Connect to an existing spreadsheet as a database
  Given I launch AOO and click Database
  When I check "Connect to an existing database file" and select "Spreadsheet"
  And I click "Next"
  When I click "Browse" and select the folder where the Spreadsheet files are
  And I click OK
  When I check "Spreadsheet files" and click Finish
  And I save it as an odb file
  Then the Tasks zone shows "Create Table in Design View" and "Use Wizard to Create Table" are disabled
  Then the Description shows nothing
  Then the Tables zone lists all csv tables
  When I check the Preview zone and select Document
  Then a snapshot of the table is listed for each table
  Then the Status bar shows Database type: Text; User: none; IP: none

Scenario: Verify comments font effect in AOO
  Given I open the sample document from svn in MS Word 2007
  Then it can be opened successfully
  When I check the font effect of text in comment
  Then it displays the same between MS Word and AOO Writer

Scenario: Format Chart Titles correctly
  Given I create a new text document
  And I create a chart in the document
  When I choose item via Main Menu -> Insert -> Titles
  Then the dialog 'Titles' shows up correctly
  When I input 'This case' in the input field 'X axis'
  When I press the 'OK' button
  Then the dialog closes correctly
  When I pick the new title and right-click on it
  Then the context menu shows up correctly
  When I choose item 'Format Title...'
  Then the dialog 'X Axis Title' shows up correctly
  When I switch to the tab page 'Font'
  When I choose 'Candara' in list box 'Font'
  And I choose 'Bold Italic' in list box 'Style'
  And I choose '15' in the list box 'Size'
  When I press 'Reset'
  Then all changes should be discarded
  When I repeat the steps for formatting the title
  When I press 'OK'
  Then the dialog 'X Axis Title' closes correctly
  When I choose item via Main Menu -> Format -> Format Selection
  Then the dialog 'X Axis Title' shows up correctly
  When I press 'Cancel'
  Then the dialog 'X Axis Title' closes correctly
