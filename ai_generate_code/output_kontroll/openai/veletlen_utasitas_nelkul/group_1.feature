# Csoport: 1
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-1810_Font_size.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-1831_Column_with_SmartArt.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html
# Teszt: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
# Teszt: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Apply graphic to paragraph

  Scenario: Apply Graphic style to paragraph
    Given New a Text Document
    When Input some paragraphs
    And Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Graphics tab
    Then The Graphic style is applied to the paragraph
    When Reopen Bullets and Numbering dialog, select another Graphic style, OK
    Then The new Graphic style is applied to the paragraph
    When Select multi paragraph, apply Graphic style
    Then The Graphic style is applied to the paragraphs
    When Apply different Graphic to other paragraphs 
    Then The Graphic styles are applied to the paragraphs

Feature: Footnotes and endnotes with custom mark

  Scenario: Check OOXML support with feature Footnotes & Endnotes (CustomMark) in AOO
    Given Check OOXML(MS Word) support with feature Footnotes&Endnotes (CustomMark), in AOO
    When Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference
    Then It displays same between MS Word and AOO Writer

Feature: Cross reference (bookmark)

  Scenario: Check OOXML support with feature Cross reference (bookmark) in AOO
    Given Check OOXML(MS Word) support with feature Cross reference(bookmark), in AOO
    When Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference
    Then It displays same between MS Word and AOO Writer

Feature: Extend Text cell properties numbers format code

  Scenario: Verify text cell properties can be applied/modified properly
    Given New a spreadsheet
    Then New spreadsheet is created
    When Enter a decimal into one cell, then select the cell
    And Enter 'Format Cells' dialog and active Numbers tab
    Then Category should be General as default, and Format code field is disabled
    When Change category
    Then Category is changed, default format in format list is selected, and related format code displays in Format code field
    When Enter your format code into Format code field
    Then Customized format code is entered, and preview in preview field should update properly
    When Make sure the customized format code is not duplicated with any pre-defined one, and click Add button
    Then New format is added into format list of related category
    When Click OK button
    Then New format should be properly applied
    When Repeat steps 2 to 7 several times
    Then Ditto
    When Enter a decimal into one cell, then select the cell
    Then Specific format should be properly applied
    When Repeat steps 9 and 10 several times
    Then Ditto
    When Undo several times, then redo several times
    Then Undo and redo should perform properly. Customized format codes should not be removed when perform undo
    When Save and close file
    Then File should be saved properly

Feature: Font size

  Scenario: Check OOXML support with feature Font size in AOO
    Given Check OOXML(MS Word) support with feature Font size, in AOO
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles 
    Then It displays same between MS Word and AOO Writer

Feature: Support 1024 columns data

  Scenario: Check validity with criteria date greater than
    Given New a spreadsheet, select a cell range and click menu 'Data -) Validity', select Criteria tab
    When select 'Date' from 'Allow'
    And select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click OK
    Then Validity dialog is closed
    When Input '02/01/08' in the range, press 'Enter'
    Then No message dialog
    When Input '01/02/08' in the range, press 'Enter'
    Then No message dialog
    When Input '01/01/08' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 6 is not accepted
    When Input '12/31/07' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 8 is not accepted

Feature: AutoText - Insert AutoText by Shortcut

  Scenario: Check AutoText functionality
    Given New a Text Document
    When Input ELE1, press F3
    Then The auto text is inserted to the document
    When Ctrl+F3 open the Auto Text dialog, check other entries shortcut, and try to insert Auto Text by Shortcut
    Then The auto text is inserted to the document
    When Modify an entry Shortcut, insert it by new shortcut
    Then The auto text is inserted to the document

Feature: Float in Float Up Direction Effect Extrance Animation in AOO

  Scenario: Check OOXML support
    Given Check OOXML(MS PowerPoint) support with feature Float in Float Up Direction Effect Extrance Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Ascend0010.pptx from svn in MS PowerPoint 2007
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Character position

  Scenario: Check OOXML support with feature Character position in AOO
    Given Check OOXML(MS Word) support with feature Character position, in AOO
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles 
    Then It displays same between MS Word and AOO Writer

Feature: Animation - Emphasis Basic Blink Effect

  Scenario: Check OOXML support with feature Blink Basic Emphasis Animation Effect in AOO
    Given Check OOXML(MS PowerPoint) support with feature Blink Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx from svn in MS PowerPoint 2007
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Underline style

  Scenario: Check OOXML support with feature Underline style in AOO
    Given Check OOXML(MS Word) support with feature Underline style, in AOO
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles 
    Then It displays same between MS Word and AOO Writer

Feature: Chart Title Format Dialog Transparency

  Scenario: Chart title format transparency tests
    Given New a Text Document
    When Create a chart with any type in the new created document
    And Choose item via Main Menu-)Insert-)Titles...
    Then The dialog 'Titles' show up correctly
    When Input 'This case' in the input field 'Y axis'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Choose item 'Format Title...'
    Then The dialog 'Y Axis Title' show up correctly
    When Choose tab page 'Area'
    Then Choose any item in the list box 'Fill' except 'none'
    When Switch to tab page 'Transparency'
    Then The spin box after it should be enabled
    When Input 75% inside the spin box
    Then No transparency applied
    When Press push button 'Reset'
    Then The Combo box selection restore to 'No transparency'
    When Choose 'Radial' in list box 'Type'
    Then The options display should be updated
    When Press push button 'OK'
    Then The dialog 'Y Axis Title' closed correctly

Feature: Table of Contents - User-Defined

  Scenario: Create and check User-Defined TOC
    Given New a Text Document
    When Insert some paragraphs, graphic, tables, objects, shapes
    Then Indexes and Tables dialog pops up
    When Input a title, select User-Defined from Type combo box
    Then Create from section is changed
    When Check on some options from Create from section, OK
    Then User-Defined table is inserted
    When Do step 4,5 to insert another User-Defined Tables
    Then Repeat the process
      
Feature: Bubble chart inherits high contrast schema

  Scenario: Check high contrast schema
    Given Bubble chart is inherit high contrast schema
    When New a document and create some data
    And Select the input data and click Create chart, select bubble
    Then Bubble chart icon inherit high contrast scheme 'High Contrast White'
    When Click Ok
    Then Bubble chart is created, check bubble inherit high contrast scheme 'High Contrast White'
    When Repeat step 2-3
    Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited

Feature: Chart Title Format Dialog Area

  Scenario: Check Chart Title Format Area
    Given New a Text Document
    When Create a chart with any type in the new created document
    And Choose item via Main Menu-)Insert-)Titles...
    Then The dialog 'Titles' show up correctly
    When Input 'This case' in the input field 'SubTitle'
    And Press push button 'OK'
    Then The dialog closed correctly
    When Pick up the new created title, and right click on it
    Then The context menu show up correctly
    When Choose item 'Format Title...'
    Then The dialog 'Subtitle' show up correctly
    When switch to tab page 'Area'
    Then The hatching list box show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Subtitle' closed correctly

Feature: Check OOXML support with feature Underline style in AOO

  Scenario: Verify Underline style works
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles
    Then It displays same between MS Word and AOO Writer

Feature: TOCSettings - BuiltInFormat - FromTemplate

  Scenario: Check TOC against MS Word 2003
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then The TOC in AOO is same with that in MS Word 2003
    And The jump function works well

Feature: TOCSettings - BuiltInFormat - Classic

  Scenario: Check Classic TOC against MS Word 2003
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then The TOC in AOO is same with that in MS Word 2003
    And The jump function works well

Feature: List Style with added paragraph style can be imported and exported in AOO

  Scenario: List style with added paragraph style
    Given launch Apache OpenOffice and new a writer document
    When input some text, and enable "style list" by "F11", switch to "Numbering styles", and select one style as "Numbering list 5"
    Then select successfully
    When click "Modify..." button to enable "Numbering style" dialog, switch to "options" tab, and select "level 10"
    Then the "paragraph style" become enabled
    When select one paragraph style as "index" or other styles, and click "ok" button to close the dialog
    Then the paragraph style is applied on the level 10

Feature: Chart context menu for drawing objects

  Scenario: Test context menu for drawing object selection
    Given New a sc document, input some data and create a chart
    When Add chart title, grid, data series etc 
    Then All chart element should be enable
    When Insert a drawing object in Chart area
    Then Insert correctly
    When Select the inserted drawing object and right click Mouse
    Then Pop Up context menu
    When Select Line
    Then Pop up Line dialog
    When Make some changes and click OK
    Then Changes applied to shape correctly

Feature: Animation - Emphasis - Basic Change Font Style Effect

  Scenario: Check support for Change Font Style Basic Emphasis Animation
    Given Check OOXML(MS PowerPoint) support with feature Change Font Style Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_25.pptx from svn in MS PowerPoint 2007
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Animation - Emphasis - Basic 75% Amount Transparency Effect

  Scenario: Check support for 75% Amount Transparency Basic Emphasis Animation
    Given Check OOXML(MS PowerPoint) support with feature 75% Amount Transparency Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx from svn in MS PowerPoint 2007
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Animation - Extrance - Crawl From Bottom Direction Effect

  Scenario: Check support for Crawl From Bottom Direction Effect Extrance Animation
    Given Check OOXML(MS PowerPoint) support with feature Crawl From Bottom Direction Effect Extrance Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx from svn in MS PowerPoint 2007
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Custom sort order predefined in preferences

  Scenario: Create custom sort order and verify
    Given Click Tools-)Options-)OpenOffice Calc-)Sort Lists
    When Click New button
    And Input custom order in Entries field
    Then Click OK to close Options
    When Launch Applications then create a sc document
    Then Input some data
    When Sort dialog pops up
    And Select an item in 'Sort first by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in alphabet order
    When Undo * Redo for several times
    Then Work correctly
    When Copy original data to another sheet
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending in custom order
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    Then Verify data sort is not lost
