# Csoport: 14
# Feltetel: veletlen_utasitas_nelkul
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

Feature: Chart Line Smooth Lines Settings

  Scenario: AOOTest-743 Adjust chart Chart type Line Smooth lines
    Given Launch Applications and create a sc document and input data
    When Select a range from the data then click Insert Chart
    And Click Finish button and a chart is created on the selected range
    And Double-click the chart to chart edit mode
    When Click Layout Chart Type
    Then Chart Type dialog pops up
    When Check 'Line' in left panel
    Then Line type is displayed in right panel
    When Select one type in type list
    Then The chart changes to the selected Line type
    When Check the option 'Smooth lines' then click button Properties
    Then Smooth Lines dialog pops up
    When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
    Then Smooth lines properties is saved
    When Click OK
    And Save and close document then re-open
    Then The chart setting is not lost

Feature: Chart Context Menu Drawing Object

  Scenario: AOOTest-730 Chart ContextMenu Drawing Object 1
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Insert a drawing object in Chart area
    Then Insert correctly
    When Select the inserted drawing object and right click Mouse
    Then Pop Up context menu as below picture
    When Select Line
    Then Pop up Line dialog
    When Make some changes and click OK
    Then Changes applied to shape correctly
    When Repeat step 4
    And Select Area
    Then Pop Up Area dialog
    When Make some changes and click OK
    Then changes applied correctly

Feature: Graphic Bullet Multilevel

  Scenario: AOOTest-245 Graphic Bullet-Multilevel
    Given launch AOO,open the sample file
    Then can open the sample file
    When Go to page6, check the multilevel graphic bullet
    Then it should be same with MS 2003 office
    When select some different level graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly
    When select some different level graphic bullet, and delete it
    Then can delete successfully
    When insert some text between two line text which have different level graphic bullets
    Then bullet will be added automatically beyond this text
    When select some different level graphic bullets and increase indent many times,and then decrease indent many times
    Then can increase decrease indent correctly
    When undo all previous steps,then redo all previous steps
    Then redo undo correctly
    When save the sample file in *.odt type,and reopen it with AOO
    Then can open it and all bullets display well
    When save the sample file in *.doc type,and reopen it with MS word 2003
    Then can open it,and all graphic bullet is shown correctly

Feature: TOC Background Graphic

  Scenario: AOOTest-661 TOC Background Graphic
    Given New a Text Document, input 3 paragraphs, apply Heading 1-3 style to them for each paragraph
    When Select menu Insert Indexes and Tables Indexes and Tables Background tab
    Then Indexes and Tables dialog pops up
    When Select Graphic from Background type
    Then TOC is inserted
    When Edit the TOC, select Background tab, select Area option ,OK
    Then The background is covered by the stretched graphic
    When Edit the TOC, select Background tab, select Position option ,click a position, such as Left ,OK
    Then Successfully

Feature: Existing SpreadSheet Table

  Scenario: AOOTest-1762 Existing SpreadSheet Table
    Given Launch AOO and click Database
    When In Database Wizard, check option "Connect to an existing database file" and select "Spreasheet" in dropdown listbox, then click "Next"
    And Click "Browse" and select folder where Spreadsheet file(s) in and click OK(one spreadsheet per one table)
    And Check option " SpreadSheet' files " and click Finish
    And Save it as an odb file
    Then Check Tasks zone (task items "Create Table in Design View" and "Use Wizard to Create Table" are disabled)
    And Check Description (Nothing in it)
    And Check Tables zone (all csv tables are listed)
    And Check Preview zone (select Document, a snapshot of table is listed for each table)
    And Check Status bar (Database type: Text; Database name/database file path: C:\text(for example); User: none; IP: none)
    When Open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn in MS Excel 2007
    And Open it in AOO
    Then It can be opened successfully
    When Check the following alignment attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

Feature: Comments Font Effect

  Scenario: AOOTest-1868 Comments font effect
    Given Open the following sample documents from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the font effect of text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Default Jumping TOC Insert Index and Table Dialog UI

  Scenario: AOOTest-656 Default jumping TOC Insert index and Table dialog UI
    Given New Text Document
    And Input two paragraphs
    When Assign the first paragraph to Heading 1 style and the second Heading 2 style
    Then Assign correctly
    When Click 'Insert Index and Tables Indexes and Tables...' and check off the preview check box
    Then Insert Index/Table dialog pop up
    When Check on the Preview check box
    Then It should be:
    When Check the Level 2-10
    Then It should same as step 4

Feature: Animation Emphasis Basic Underline Effect

  Scenario: AOOTest-1786 Animation-Emphasis-Basic-Underline Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_ 40.pptx from svn in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Writer Chart Title Format DLG Font

  Scenario: AOOTest-649 Writer Chart Title Format DLG Font
    Given New a Text Document
    And Create a chart with any type in the new created document
    When Chose item via Main Menu Insert Titles...
    Then The dialog 'Titles' show up correctly
    When Input 'This case' in the input field 'X axis'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Chose item 'Format Title...'
    Then The dialog 'X Axis Title' show up correctly
    When Switch to tab page 'Font'
    And Chose 'Candara' in list box 'Font'
    And Chose 'Bold Italic' in list box 'Style'
    And Chose '15' in the list box 'Size'
    And Press push button 'Reset'
    Then All the changes given in step 9-11 should be discard
    When Repeat step 9-11
    And Press push button 'OK'
    Then The dialog 'X Axis Title' closed correctly
    When Chose item via Main Menu Format Format Selection...
    Then The Dialog 'X Axis Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'X Axis Title' closed correctly
