# Csoport: 14
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-245_Graphic_Bullet-Multilevel.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html
# Teszt: AOOTest-1762_Existing_SpreadSheet_Table.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html

Feature: Adjust Chart Line Smoothness
  Scenario: Modify Chart line smoothness properties
    Given I launch the application and create a spreadsheet document
    And I input the following data
      | Item | Units | Counts | Total |
      | Binders | $3.00 | 38 | $114.00 |
      | Desk | $5.00 | 47 | $235.00 |
      | PEN | $8.00 | 34 | $272.00 |
      | Pen Sets | $12.00 | 15 | $180.00 |
      | Pencils | $1.00 | 55 | $55.00 |
    When I select the data range and insert a chart
    And I finish creating the chart
    And I double-click the chart to edit
    And I navigate to Layout then Chart Type
    And I check Line in the left panel
    And I select a type in the list
    And I check Smooth lines and click Properties
    And I check Cubic spline or B-Spline and adjust settings
    And I click OK
    And I save, close, and re-open the document
    Then the chart settings are preserved

Feature: Chart Context Menu Drawing Objects
  Scenario: Context menu functionality for drawing objects in charts
    Given I have a spreadsheet document with a chart
    And I have added a chart title and grid
    When I insert a drawing object into the chart area
    And I select the drawing object and right-click
    And I select Line from the context menu
    And I apply changes and click OK
    And I select the drawing object and right-click
    And I select Area from the context menu
    And I apply changes and click OK
    Then the changes are applied to the objects correctly

Feature: Graphic Bullet Import
  Scenario: Multi-level graphic bullet import and modification
    Given I open a document containing graphic bullets
    When I verify the multi-level graphic bullet format
    And I modify the format of different level bullets
    And I delete selected graphic bullets
    And I insert text between lines with different level bullets
    And I increase and decrease the indent of bullets
    And I undo and redo the previous steps
    And I save the file as ODT and reopen it
    And I save the file as DOC and reopen it in MS Word 2003
    Then the graphic bullets display correctly

Feature: TOC Graphic Background
  Scenario: Setting a graphic background for the Table of Contents
    Given I have a text document with three paragraphs with Heading 1-3 styles
    When I navigate to Insert then Indexes and Tables then Indexes and Tables
    And I select the Background tab
    And I select Graphic as the background type
    And I edit the TOC and select Area in the Background tab
    And I edit the TOC and select Position in the Background tab
    Then the TOC background is updated accordingly

Feature: Spreadsheet Table Database Connection
  Scenario: Connect database to an existing spreadsheet
    Given JRE is properly installed
    When I launch Database wizard
    And I select Connect to an existing database file and choose Spreadsheet
    And I browse to the spreadsheet file
    And I select Spreadsheet files and click Finish
    And I save the result as an ODB file
    Then the Tasks zone is disabled
    And the Tables and Preview zones display the spreadsheet data
    And the Status bar reflects the correct database type

Feature: Spreadsheet Alignment Compatibility
  Scenario: Compare alignment between MS Excel and AOO Calc
    Given I have a sample document MS2007FFCSC_CellStyle_Alignment.xlsx
    When I open the file in MS Excel 2007
    And I open the same file in AOO
    Then the alignment attributes display identically in both applications

Feature: Comments Font Effect
  Scenario: Verify OOXML comment font effect support
    Given I have sample documents containing comments with font effects
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then the font effects in comments appear identical in both applications

Feature: TOC Preview Dialog UI
  Scenario: Verify TOC preview functionality
    Given I have a text document with two paragraphs
    And I assign Heading 1 and Heading 2 styles to the paragraphs
    When I open the Insert Index/Table dialog
    And I toggle the Preview check box
    Then the preview updates to reflect the level 2-10 changes

Feature: Animation Emphasis
  Scenario: Verify Underline Basic Emphasis animation
    Given I have an OOXML PowerPoint document with animation
    When I open the document in MS PowerPoint 2007
    And I play the animation
    And I open the document in AOO Impress
    And I play the animation
    Then the animation effect displays identically

Feature: Writer Chart Title Formatting
  Scenario: Format chart title font in Writer
    Given I have a chart in a text document
    When I open the Titles dialog
    And I set the X axis title to This case
    And I open the Format Title context menu
    And I navigate to the Font tab
    And I select font Candara, style Bold Italic, and size 15
    And I press Reset
    And I re-apply the font settings and click OK
    Then the chart title formatting is applied correctly
