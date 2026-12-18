# Csoport: 13
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
# Teszt: AOOTest-1895_Comments_numbering.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-1809_Font_name.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
# Teszt: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
# Teszt: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
# Teszt: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-1783_Character_border.html
# Teszt: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: AOO Testing for Various Functionalities

  Background:
    Given a valid Apache OpenOffice environment is set up

  Scenario: AOOTest-251 Graphic Bullet Export Multilevel
    Given the sample file "AOOTest-251_Graphic_Bullet-Export-Multilevel.html" is open in AOO
    When I verify bullet display
    Then all bullets should display well
    When I insert text between two level graphic bullets on page 6
    Then a bullet should be added automatically
    When I select and modify a different level graphic bullet
    Then it should modify successfully
    When I select and delete a different level graphic bullet
    Then it should delete successfully
    When I undo all previous steps and redo all previous steps
    Then undo/redo should be ok
    When I save the sample file as a *.doc file and reopen it in AOO
    Then all graphic bullets should display well
    When I close the sample file and reopen it in MS Word 2003
    Then all graphic bullets should display well

  Scenario: AOOTest-1895 Comments Numbering
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSW_Comment_numbering0000.docx" in MS Word 2007
    And I open it in AOO
    Then it should open successfully
    When I check bullet text in comments between step 1 and step 2
    Then it should display the same in step 1 and step 2

  Scenario: AOOTest-371 Data Subtotals Recalculates
    Given I launch the application and create a new spreadsheet document
    When I insert data for subtotals
    And I select the cell range to calculate subtotals
    Then the 'Subtotal' dialog should appear and use the first column label as default
    When I select a column label to group the data
    And I select the checkbox for numbers to subtotal
    And I select a function in 'Use function' box
    And I click 'OK'
    Then subtotal results should display in hierarchy according to the grouping
    When I change values in some source data cells
    Then the subtotal results should be recalculated and refreshed

  Scenario: AOOTest-1909 Animation Emphasis Basic Style
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx" in MS PowerPoint 2007
    And I play it and see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-665 TOC Entries Structures
    When I create a new text document
    And I apply Heading 1-3 style to 3 paragraphs
    And I open the Insert Indexes and Tables in Entries tab and select Level 1
    Then the Indexes and Tables dialog should pop up
    When I configure TOC settings accordingly
    Then TOC should be inserted successfully

  Scenario: AOOTest-1809 Font Name
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_Font0000.docx" in MS Word 2007
    And I open it in AOO
    Then it should open successfully
    When I check character styles
    Then it should display the same between MS Word and AOO Writer

  Scenario: AOOTest-798 UI Wording Context Menu
    When I create a new SW document
    And I input a chart and right click
    Then the UI wording should be checked

  Scenario: AOOTest-1845 Animation Emphasis Grow Shrink
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_GrowShrink0110.pptx" in MS PowerPoint 2007
    And I play it and see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-669 TOC Type Table of Contents
    When I create a new text document
    And I input 10 paragraphs and apply Heading styles
    And I open Indexes and Tables dialog
    And I configure the TOC settings
    Then the TOC should be inserted successfully

  Scenario: AOOTest-248 Graphic Bullet Export Customized
    Given the sample file is open in Symphony
    When I check the bullet display
    Then all bullets should display correctly
    When I insert text between customized graphic bullets
    Then a bullet should be added automatically
    When I select and modify a customized graphic bullet
    Then it should modify successfully
    When I select and delete a customized graphic bullet
    Then it should delete successfully
    When I undo and redo all previous steps
    Then undo/redo should be ok
    When I save as *.doc and reopen in MS Office 2003
    Then graphic bullets should display well

  Scenario: AOOTest-78 TOC Settings Extra Content
    Given I have a sample file downloaded
    When I open the sample file in AOO
    Then it should open successfully
    When I check TOC in the first page compared to MS Word 2003
    Then TOC in AOO should match that in MS Word 2003
    When I save it as DOC format
    Then it should save successfully
    When I close the DOC file and repeat the steps
    Then I should see the same results

  Scenario: AOOTest-670 TOC Type Table of Objects
    When I create a new SW
    And I insert objects with names and captions
    And I open Indexes and Tables dialog
    And I configure the settings for inserting a table of objects
    Then the table should be inserted

  Scenario: AOOTest-1777 Animation Emphasis Font Color Effect
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_15.pptx" in MS PowerPoint 2007
    And I play it to see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-1981 Animation Entrance Shape Effect
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_Diamond0010.pptx" in MS PowerPoint 2007
    And I play it to see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-403 Function Select Multiple Cell Range
    When I launch the application and create a new SC document
    And I access the 'Validity' dialog
    And I select a cell range outside the dialog
    And I complete the selection
    And I confirm the selection in the dialog
    Then a message box should pop up

  Scenario: AOOTest-1790 Animation Emphasis Shimmer Effect
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_60.pptx" in MS PowerPoint 2007
    And I play it to see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-1877 Animation Emphasis Spin Clockwise
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_Spin0050.pptx" in MS PowerPoint 2007
    And I play it to see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-644 Writer Chart Legend Position and Size
    When I create a new text document
    And I create a chart
    And I select the legend in the chart
    And I access the 'Position and Size' context menu
    And I configure the properties accordingly
    Then the changes should be reflected correctly
    When I press CTRL+Z to undo modifications
    Then modifications should be undone
    When I redo the modifications
    Then they should be redone

  Scenario: AOOTest-1783 Character Border
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" in MS Word 2007
    And I open it in AOO
    Then it should open successfully
    When I check character styles
    Then it should display the same between MS Word and AOO Writer

  Scenario: AOOTest-1991 Animation Entrance Ease In Effect
    Given I have an Apache.org account to access sample documents
    When I open the sample document "FFCMS2007FFCSD_Animation_EaseIn0010.pptx" in MS PowerPoint 2007
    And I play it to see animation effect
    And I open it in AOO
    Then it should play with the same animation effect

  Scenario: AOOTest-51 Manual Breaks Line Break
    When I start AOO Writer
    And I input text with line breaks
    And I delete a line break
    Then it should show correctly
    When I save as ODT and DOC formats
    Then it should save successfully

  Scenario: AOOTest-1765 Create Table in Design View
    When I launch AOO and click "Database"
    And I select "open an existing database file" 
    And I create a table in design view
    Then it should allow field creation
    When I save table design
    Then it should reflect in the database window with the correct name
