# Csoport: 157
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-723_Chart_ContextMenu_ChartArea.html
# Teszt: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
# Teszt: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
# Teszt: AOOTest-100_Table-Cell_Protect.html
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html
# Teszt: AOOTest-746_Adjust_chart_Chart_type_Pie.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html
# Teszt: AOOTest-724_Chart_ContextMenu_ChartFloor.html

Feature: Chart Context Menu Chart Area
  Scenario: Test context menu can work well when select chart area
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select chart area
    Then Chart area is select correctly. Like below picture
    When Right click mouse
    Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
    When Select Format Chart Area
    Then Chart Area dialog is pop up
    When Make some setting on Chart Area dialog and click ok
    Then Setting applied to chart area correctly.
    When Repeat step 3 and setp 4
    And Select Insert Titles
    Then Pop up insert title dialog
    When Input title and click OK
    Then Title is create successfully.
    When Repeat setp3 and step 4
    And Select Chart Type
    Then Chart Type dialog pop up correctly
    When Change type and click Ok
    Then change correctly.

Feature: Footnotes Endnotes FootnotesPosition
  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (FootnotesPosition), in AOO
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007 (see attached screenshot: MS2007FFCSW_CrossReference_Bookmark0000.jpg)
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Adjust chart Chart type Column 3D
  Scenario: Adjust chart Chart type Column 3D
    Given Launch Applications and create a sc document and input data,such as this Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    And Select a range from the data then click Insert-)Chart.
    And Click Finish button and a chart is created on the selected range.
    And Double-click the chart to chart edit mode.
    When Click Layout-)Chart Type.
    Then Chart Type dialog pops up.
    When Check Column in left panel.
    Then Column type is displayed in right panel.
    When Select one type in type list:
    Then The chart changes to the selected 3D type.
    When Change the 3D Look to Simple or Realistic.
    Then The chart changes to the setting.
    When Change the 3D Look Shape:
    Then The chart changes to the setting.
    When Click OK.
    And Save and close document then re-open.
    Then The chart setting is not lost.

Feature: Table Cell Protect
  Scenario: test set table cell protect
    Given Open AOO
    When New a writer document
    Then New successfully
    When insert a table,and set all table cell protect
    Then setting successfully
    When save to odt,close and reopen to check the table cell protect setting
    Then setting as step2
    When save to doc,close and reopen to check the table cell protect setting
    Then setting as step 2
    When close AOO
    Then close successfully

Feature: Writer 2D Chart ChartWall TransparencyTab Via ContextMenu Cancel
  Scenario: Writer 2D Chart ChartWall TransparencyTab Via ContextMenu Cancel
    Given New a Text Document;
    When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
    And Double click on the chart to trigger the Chart Wall dialogue;
    Then The Chart Wall dialogue should pop out;
    When Go to Area tab and select color from drop down combo box from Fill; then go to Transparency tab;
    And From the Transparency mode, select no transparency;
    Then Verify no transparency applied for the selected color;
    When Select transparency radio box and change its value by up/down arrow, from 0% to 100%;
    Then Verify the color will become increasingly transparent as the value increases; and when the value is 100%, it become blank area;
    When Select gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area;
    Then Verify the style will change accordingly;
    When Repeat step4 to step7 for Gradient;
    Then The same as above;
    When Repeat step4 to step7 for Hatching;
    Then The same as above;
    When Repeat step4 to step7 for Bitmap;
    Then The same as above;
    When Click on the CANCEL button of the dialogue;
    Then NO changes applies;
    When Click undo/redo from the edit menu;
    Then Verify the undo and redo works correctly;

Feature: Animation Emphasis Basic Grow Shrink Vertical Direction Larger Amount Effect
  Scenario: Check OOXML(MS PowerPoint) support with feature Grow/Shrink Vertical Direction Larger Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_GrowShrink0130.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: List Style defined list add Paragraph style
  Scenario: the defined list with added paragraph can be imported and exported in AOO
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text,and enable "Styles and Formatting" dialog by "F11"
    Then "Styles and Formatting" dialog pop up
    When click any style and from context menu select "New" to create a new paragraph style, in 'Organizer' tab input "NEW_Paragraph" in name edit box, click 'OK' to close the dialog
    Then A new paragraph style named "NEW_Paragraph" successfully create in the paragraph style list
    When Select "NEW_Paragraph" style in paragraph style list of "Styles and Formatting" dialog, click "Modify" from context menu and switch to "Outline & Numbering" tab
    And select "Level 1" from "Outline level" list box, select "Numbering 1" from "Number Style" list box, click 'OK' button to close the dialog
    And Select some paragraphs and from 'Styles and Formatting' dialog, double click style 'NEW_Paragraph' to apply the style
    Then The selected paragraphs are set default numbering
    When Save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shown same effect with previous step

Feature: Adjust chart Chart type Pie
  Scenario: Adjust chart Chart type Pie
    Given Launch Applications and create a sc document and input data,such as this Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    And Select a range from the data then click Insert-)Chart.
    And Click Finish button and a chart is created on the selected range.
    And Double-click the chart to chart edit mode.
    When Click Layout-)Chart Type.
    Then Chart Type dialog pops up.
    When Check 'Pie' in left panel.
    Then Pie type is displayed in right panel.
    When Select one type in type list:
    Then The chart changes to the selected Pie type.
    When Check the option '3D Look'.
    Then The chart changes to the setting.
    When Click OK.
    And Save and close document then re-open.
    Then The chart setting is not lost.

Feature: CoreFunctionFilter Auto Filter Top 10
  Scenario: CoreFunctionFilter Auto Filter Top 10
    Given Create a spreadsheet document.
    When Input a list of numbers (at least 20 numbers) in a column and a label in the first cell of the data range. Then select all of them.
    And Click the menu 'Data -) Filter -) Auto Filter'.
    Then A small icon button is added at the top right corner of the first cell of the list.
    When Click the icon button and select 'Top 10' in the popped list box.
    Then Only the numbers in top 10 are displayed.

Feature: Chart Context Menu ChartFloor
  Scenario: Test context menu can work well when select chart Floor
    Given New a sc document, input some data and create a 3D chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select chart floor
    Then Chart area is select correctly. Like below picture
    When Right click mouse
    Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
    When Select 3D View
    Then 3D View dialog is pop up
    When Make some setting on 3D View dialog and click ok
    Then Setting applied correctly.
