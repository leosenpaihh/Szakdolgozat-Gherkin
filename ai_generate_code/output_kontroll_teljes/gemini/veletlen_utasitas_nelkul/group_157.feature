# Csoport: 157
# Feltetel: veletlen_utasitas_nelkul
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

Feature: Chart Context Menu and Elements Management

  Scenario: Test context menu can work well when select chart area
    Given a new spreadsheet document with data and a created chart
    And all chart elements are enabled
    When I select the chart area
    And I right click the mouse
    Then a context menu should appear
    When I select Format Chart Area
    Then the Chart Area dialog should pop up
    When I apply settings in the Chart Area dialog and click ok
    Then the settings should be applied to the chart area
    When I select Insert Titles
    Then the insert title dialog should appear
    When I input a title and click OK
    Then the title should be created
    When I select Chart Type
    Then the Chart Type dialog should appear
    When I change the chart type and click OK
    Then the chart type should be updated

  Scenario: Check OOXML support with feature Footnotes and Endnotes
    Given I have a sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
    When I open it in MS Word 2007
    And I open it in AOO Writer
    Then the display of the bookmark as cross reference should be the same in both applications

  Scenario: Adjust chart type to Column 3D
    Given a spreadsheet document with input data
    And a chart created from the data
    And the chart is in edit mode
    When I click Layout then Chart Type
    Then the Chart Type dialog should appear
    When I check Column in the left panel
    Then Column type should be displayed in the right panel
    When I select a 3D type in the type list
    Then the chart should change to the selected 3D type
    When I change the 3D Look to Simple or Realistic
    Then the chart should update accordingly
    When I change the 3D Look Shape
    Then the chart should update accordingly
    When I click OK
    And I save, close, and re-open the document
    Then the chart setting should be preserved

  Scenario: Test set table cell protect
    Given a new writer document
    When I insert a table and set all cells to protect
    And I save to odt, close, and reopen
    Then the table cell protection should be maintained
    When I save to doc, close, and reopen
    Then the table cell protection should be maintained

  Scenario: Writer 2D Chart Wall Transparency via Context Menu
    Given a new text document with a 2D chart
    When I double click the chart to trigger the Chart Wall dialogue
    And I go to the Area tab and select a fill color
    And I go to the Transparency tab and select no transparency
    Then no transparency should be applied
    When I change the transparency value from 0% to 100%
    Then the color should become increasingly transparent until it becomes a blank area
    When I select gradient and change the style settings
    Then the style should change accordingly
    When I repeat the process for Hatching and Bitmap
    Then the styles should change accordingly
    When I click the CANCEL button
    Then no changes should be applied
    When I click undo and redo
    Then the actions should work correctly

  Scenario: Check OOXML support with animation effect
    Given I have a sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx
    When I play the presentation in MS PowerPoint 2007
    And I open it in AOO
    And I play the presentation in AOO Impress
    Then the animation effect should be the same as in MS PowerPoint

  Scenario: List style defined list add Paragraph style
    Given a new writer document
    When I input text and open the Styles and Formatting dialog
    And I create a new paragraph style named NEW_Paragraph
    And I set the outline level to Level 1 and Numbering 1
    And I apply the NEW_Paragraph style to selected paragraphs
    And I save to an odt file and reopen it
    Then the numbering effect should be preserved

  Scenario: Adjust chart type to Pie
    Given a spreadsheet document with input data
    And a chart created from the data
    And the chart is in edit mode
    When I click Layout then Chart Type
    Then the Chart Type dialog should appear
    When I check Pie in the left panel
    Then Pie type should be displayed in the right panel
    When I select a Pie type
    Then the chart should update to the selected Pie type
    When I check the 3D Look option
    Then the chart should update
    When I click OK
    And I save, close, and re-open the document
    Then the chart setting should be preserved

  Scenario: Core Function Filter Auto Filter Top 10
    Given a spreadsheet document with at least 20 numbers in a column
    When I click Data then Filter then Auto Filter
    Then a filter icon button should appear at the top of the list
    When I click the icon and select Top 10
    Then only the top 10 numbers should be displayed

  Scenario: Test context menu can work well when select chart Floor
    Given a new spreadsheet document with a 3D chart
    And all chart elements are enabled
    When I select the chart floor
    And I right click the mouse
    Then a context menu should appear
    When I select 3D View
    Then the 3D View dialog should appear
    When I apply settings in the 3D View dialog and click ok
    Then the settings should be applied correctly
