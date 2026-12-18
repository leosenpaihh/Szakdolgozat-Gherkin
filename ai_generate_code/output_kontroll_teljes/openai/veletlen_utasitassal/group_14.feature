# Csoport: 14
# Feltetel: veletlen_utasitassal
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

Feature: Chart Functionality and Document Handling

  Background:
    Given the application is launched

  Scenario Outline: Adjust chart settings
    Given a new document is created and the following data is input:
      | Item       | Units | Counts | Total   |
      | Binders    | 3.00  | 38     | 114.00  |
      | Desk       | 5.00  | 47     | 235.00  |
      | PEN        | 8.00  | 34     | 272.00  |
      | Pen Sets   | 12.00 | 15     | 180.00  |
      | Pencils    | 1.00  | 55     | 55.00   |
    When a range from the data is selected and Insert -> Chart is clicked
    And the Finish button is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked to enter edit mode
    Then the Layout -> Chart Type dialog pops up
    And 'Line' is checked in the left panel
    And the chart changes to the selected Line type
    And 'Smooth lines' option is checked and Properties button is clicked
    Then the Smooth Lines dialog pops up
    And 'Cubic spline' or 'B-Spline' is checked
    And Resolution and Data points order are adjusted and OK is clicked
    Then the smooth lines properties are saved
    When OK is clicked
    And the document is saved and closed, then reopened
    Then the chart setting is not lost

  Scenario Outline: Context menu functionality for drawing objects
    Given a new document is created and data is input to create a chart
    When a drawing object is inserted in the chart area
    And the drawing object is selected and right-clicked
    Then a context menu appears
    When Line is selected
    Then the Line dialog pops up
    When changes are made and OK is clicked
    Then changes are applied to the shape correctly
    When the context menu is opened again and Area is selected
    Then the Area dialog pops up
    When changes are made and OK is clicked
    Then changes are applied correctly

  Scenario Outline: Importing graphic bullets from MS Word
    Given the AOO application is opened with the sample file
    When page 6 is checked for multilevel graphic bullets
    Then it should match with MS Office 2003
    When different levels of graphic bullets are selected and modified
    Then bullets will be modified correctly
    When different levels of graphic bullets are deleted
    Then they can be deleted successfully
    When text is inserted between lines with different level graphic bullets
    Then bullets will be added automatically
    When different levels of graphic bullets have indent adjusted
    Then indent can be increased or decreased correctly
    When all previous steps are undone and redone
    Then redo and undo works correctly
    When the sample file is saved as *.odt and reopened
    Then all bullets display well
    When the sample file is saved as *.doc and reopened in MS Word 2003
    Then all graphic bullets are shown correctly

  Scenario Outline: Table of Contents formatting
    Given a new Text Document is created and three paragraphs are input
    And Heading 1-3 styles are applied respectively
    When Insert -> Indexes and Tables -> Background tab is selected
    Then the Indexes and Tables dialog pops up
    When Graphic is selected from Background type
    Then TOC is inserted
    When the TOC is edited to select Area and OK is clicked
    Then the background is covered by the stretched graphic
    When the TOC is edited to select Position option and clicked
    Then the position is set successfully

  Scenario Outline: Connecting to an existing spreadsheet
    Given AOO is launched and Database is clicked
    When the option "Connect to an existing database file" is checked and "Spreadsheet" is selected
    And Browse is clicked to select the folder with Spreadsheet files
    And the option "Spreadsheet files" is checked and Finish is clicked
    And the file is saved as an odb file
    Then tasks "Create Table in Design View" and "Use Wizard to Create Table" are disabled
    And the Description area is empty
    Then csv tables are listed in the Tables zone
    And a snapshot of the table is displayed for each table in the Preview zone
    And the Status bar shows Database type as Text and path

  Scenario Outline: Comments with font effects
    Given the sample document is opened in MS Word 2007
    When it is opened in AOO
    Then it can be opened successfully
    When the font effect of text in comment is checked
    Then the display in AOO matches with MS Word

  Scenario Outline: Default jumping TOC and Insert dialog
    Given a new Text Document is created
    When two paragraphs are inputted
    And Heading 1 style is assigned to the first paragraph and Heading 2 style to the second
    Then the styles should be assigned correctly
    When Insert -> Index and Tables -> Indexes and Tables... is clicked and the preview checkbox is checked
    Then the Insert Index/Table dialog pops up
    When the Preview checkbox is checked
    Then it displays correctly
    When Levels 2-10 are checked
    Then they should match with previous steps

  Scenario Outline: Underline Basic Emphasis Animation Effect
    Given the sample document is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO
    Then the animation displays the same as in MS PowerPoint

  Scenario Outline: Formatting chart title
    Given a new Text Document is created
    When a chart is created in the new document
    And Main Menu -> Insert -> Titles... is selected
    Then the Titles dialog shows up correctly
    When 'This case' is input in the 'X axis' field
    And OK is pressed
    Then the dialog closes correctly
    When the new title is picked up and right-clicked
    Then the context menu shows up correctly
    When 'Format Title...' is selected
    Then the X Axis Title dialog shows up correctly
    When the Font tab is switched
    Then selections are made for Font, Style, and Size
    When Reset is pressed
    Then all changes from previous steps should be discarded
    When the steps are repeated and OK is pressed
    Then the X Axis Title dialog closes correctly
    When Main Menu -> Format -> Format Selection... is chosen
    Then the X Axis Title dialog should show up correctly
    When Cancel is pressed
    Then the X Axis Title dialog closes correctly
