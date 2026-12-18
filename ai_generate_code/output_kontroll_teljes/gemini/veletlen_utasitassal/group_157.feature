# Csoport: 157
# Feltetel: veletlen_utasitassal
# AI: GEMINI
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

Feature: Apache OpenOffice Functionality Testing

Background:
  Given Apache OpenOffice is launched

Scenario: Test Chart Context Menu - Chart Area
  Given a new spreadsheet document is created with data and a chart
  And all chart elements are enabled
  When I select the chart area
  And I right click the mouse
  Then the context menu should display
  When I select Format Chart Area
  Then the Chart Area dialog should pop up
  When I apply settings in the Chart Area dialog and click OK
  Then the settings should be applied to the chart area
  When I select Insert Titles and input a title
  Then the title should be created successfully
  When I select Chart Type and change the chart type
  Then the chart type should change correctly

Scenario: Check Footnotes and Endnotes support for OOXML
  Given a sample document MS2007FFCSW_CrossReference_Bookmark0000.docx exists
  When I open the document in MS Word 2007
  And I open the same document in AOO Writer
  Then the display of cross-referenced bookmarks should be identical in both applications

Scenario Outline: Adjust Chart Type for Data
  Given a spreadsheet with sample data is created
  And a chart is created from the data range
  And the chart is in edit mode
  When I click Layout and select Chart Type
  Then the Chart Type dialog should pop up
  When I select <type> in the left panel
  Then <type> should be displayed in the right panel
  When I select a style from the type list
  And I apply 3D settings
  And I click OK
  And I save, close, and re-open the document
  Then the chart settings should be preserved

  Examples:
    | type   |
    | Column |
    | Pie    |

Scenario: Protect Table Cells
  Given a new writer document
  And I insert a table and set all cells to protect
  When I save the document as odt and reopen it
  Then the cell protection setting should be maintained
  When I save the document as doc and reopen it
  Then the cell protection setting should be maintained

Scenario: Writer 2D Chart Wall Transparency
  Given a new text document with a 2D chart
  When I double click the chart to trigger the Chart Wall dialogue
  And I navigate to the Area tab and select a fill color
  And I navigate to the Transparency tab
  And I select no transparency
  Then no transparency should be applied
  When I adjust the transparency percentage from 0% to 100%
  Then the color should become increasingly transparent
  When I apply gradient, hatching, or bitmap settings
  Then the style should change accordingly
  When I click the CANCEL button
  Then no changes should be applied

Scenario: Animation Grow Shrink Effect
  Given a sample animation document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx exists
  When I play the presentation in MS PowerPoint 2007
  And I open the document in AOO Impress
  And I play the presentation
  Then the animation effect should be identical to the one in MS PowerPoint

Scenario: List Style with Added Paragraph Style
  Given a new writer document
  And I open the Styles and Formatting dialog
  When I create a new paragraph style named "NEW_Paragraph"
  And I set the Outline level to "Level 1" and Numbering style to "Numbering 1"
  And I apply "NEW_Paragraph" to selected paragraphs
  And I save and reopen the document
  Then the numbering effect should be preserved

Scenario: Auto Filter Top 10
  Given a spreadsheet with a column of at least 20 numbers
  When I select the data range
  And I navigate to Data, Filter, Auto Filter
  Then an icon should be added to the first cell
  When I click the icon and select "Top 10"
  Then only the top 10 numbers should be displayed

Scenario: Test Chart Context Menu - Chart Floor
  Given a new spreadsheet document with a 3D chart
  When I select the chart floor
  And I right click the mouse
  Then the context menu should display
  When I select 3D View
  Then the 3D View dialog should pop up
  When I modify 3D View settings and click OK
  Then the settings should be applied correctly
