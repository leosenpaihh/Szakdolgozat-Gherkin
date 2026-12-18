# Csoport: 157
# Feltetel: veletlen_utasitassal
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

Feature: Chart Context Menu - Chart Area
  Scenario: Test context menu functionality when chart area is selected
    Given a new spreadsheet document with data and a chart
    And chart title, grid, and data series are added with all chart elements enabled
    When the chart area is selected
    Then the chart area is selected correctly
    When the user right-clicks the mouse
    Then the context menu is displayed
    When Format Chart Area is selected
    Then the Chart Area dialog is displayed
    When settings are made on the Chart Area dialog and OK is clicked
    Then the settings are applied to the chart area correctly

    When the chart area is selected and right-clicked again
    And Insert Titles is selected
    Then the Insert Title dialog is displayed
    When a title is entered and OK is clicked
    Then the title is created successfully

    When the chart area is selected and right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog is displayed
    When the type is changed and OK is clicked
    Then the chart type is changed correctly

Feature: Footnotes and Endnotes - Footnotes Position
  Scenario: Check OOXML MS Word support for Footnotes and Endnotes FootnotesPosition in AOO
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the bookmark cross reference display in AOO Writer is the same as in MS Word

Feature: Adjust Chart - Chart Type Column 3D
  Background:
    Given a spreadsheet document with data including Item, Units, Counts, and Total columns
    And a chart is created from the selected data range
    And the chart is in chart edit mode

  Scenario: Adjust chart type to Column 3D
    When Layout - Chart Type is clicked
    Then the Chart Type dialog is displayed
    When Column is checked in the left panel
    Then the Column type is displayed in the right panel
    When a type is selected in the type list
    Then the chart changes to the selected 3D type
    When the 3D Look is changed to Simple or Realistic
    Then the chart changes to the setting
    When the 3D Look Shape is changed
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved, closed, and reopened
    Then the chart setting is not lost

Feature: Table Cell Protect
  Scenario: Set table cell protect and verify persistence
    Given AOO is open
    When a new writer document is created
    Then it is created successfully
    When a table is inserted and all table cells are protected
    Then the setting is successful
    When the document is saved to odt, closed, and reopened
    Then the table cell protect setting is as in step 2
    When the document is saved to doc, closed, and reopened
    Then the table cell protect setting is as in step 2
    When AOO is closed
    Then it is closed successfully

Feature: Writer 2D Chart - Chart Wall Transparency Tab via Context Menu Cancel
  Scenario: Verify Chart Wall transparency settings are discarded on Cancel
    Given a new text document
    When Insert - Object - Chart is selected and a 2D chart is created
    And the chart is double-clicked to open the Chart Wall dialog
    Then the Chart Wall dialog is displayed
    When the Area tab is opened and a color is selected from the Fill drop down
    And the Transparency tab is opened
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and the value is changed from 0% to 100%
    Then the color becomes increasingly transparent as the value increases and is blank at 100%
    When the gradient radio button is selected and type, CenterX, CenterY, Angle, Border, Start Value, and End Value are changed
    Then the style changes accordingly
    When the same steps are repeated for Gradient
    Then the same as above
    When the same steps are repeated for Hatching
    Then the same as above
    When the same steps are repeated for Bitmap
    Then the same as above
    When the CANCEL button of the dialog is clicked
    Then no changes are applied
    When undo/redo is clicked from the edit menu
    Then undo and redo work correctly

Feature: Animation Emphasis Basic Grow Shrink Vertical Direction Larger Amount Effect
  Scenario: Check OOXML MS PowerPoint support for Grow/Shrink Vertical Direction Larger Amount animation effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or F5
    Then the display is the same between MS PowerPoint and AOO Impress

Feature: List Style - Defined List with Added Paragraph Style
  Scenario: Defined list with added paragraph style is imported and exported in AOO
    Given Apache OpenOffice is launched and a new writer document is created
    Then it is created successfully
    When some text is entered and the Styles and Formatting dialog is opened by F11
    Then the Styles and Formatting dialog is displayed
    When a style is clicked and New is selected from the context menu to create a paragraph style
    And NEW_Paragraph is entered in the Organizer tab name field and OK is clicked
    Then a new paragraph style named NEW_Paragraph is created in the paragraph style list
    When NEW_Paragraph is selected in the Styles and Formatting dialog
    And Modify is clicked from the context menu and the Outline & Numbering tab is opened
    And Level 1 is selected from the Outline level list box and Numbering 1 from the Number Style list box and OK is clicked
    Then the settings are applied
    When some paragraphs are selected and NEW_Paragraph is double-clicked in the Styles and Formatting dialog
    Then the selected paragraphs are set to default numbering
    When the document is saved to odt and reopened with AOO
    Then the numbering is the same effect as in the previous step

Feature: Adjust Chart - Chart Type Pie
  Background:
    Given a spreadsheet document with data including Item, Units, Counts, and Total columns
    And a chart is created from the selected data range
    And the chart is in chart edit mode

  Scenario: Adjust chart type to Pie
    When Layout - Chart Type is clicked
    Then the Chart Type dialog is displayed
    When Pie is checked in the left panel
    Then the Pie type is displayed in the right panel
    When a type is selected in the type list
    Then the chart changes to the selected Pie type
    When the 3D Look option is checked
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved, closed, and reopened
    Then the chart setting is not lost

Feature: Core Function Filter - Auto Filter - Top 10
  Scenario: Apply Top 10 Auto Filter
    Given a spreadsheet document is created
    When a list of at least 20 numbers is entered in a column and a label in the first cell of the data range
    And all of them are selected
    And Data - Filter - Auto Filter is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and Top 10 is selected in the popped list box
    Then only the numbers in top 10 are displayed

Feature: Chart Context Menu - Chart Floor
  Scenario: Test context menu functionality when chart floor is selected
    Given a new spreadsheet document with data and a 3D chart
    And chart title, grid, and data series are added with all chart elements enabled
    When the chart floor is selected
    Then the chart area is selected correctly
    When the user right-clicks the mouse
    Then the context menu is displayed
    When 3D View is selected
    Then the 3D View dialog is displayed
    When settings are made on the 3D View dialog and OK is clicked
    Then the settings are applied correctly
