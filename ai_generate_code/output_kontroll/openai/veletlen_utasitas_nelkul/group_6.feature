# Csoport: 6
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-1804_Character_scale.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-1805_Character_shade.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-1968_Footnotes_Endnotes_numbering.html
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-1783_Character_border.html
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html

Feature: OOXML Support in AOO
  
  Background: 
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML(MS Word) support with feature Font style
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS PowerPoint) support with feature Blinds Horizontal Direction Effect Extrance Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (EndnotesPosition)
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Verify Custom TOC styles have same looking with that in MS Word 2003
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    And Check the TOC in first page, and compare it with that in MS Word 2003.
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003.
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for all sample files
    Then ditto

  Scenario: Validate sorting functionality in spreadsheet
    Given Launch application then create a sc document
    When Input some data then click Data-)Sort in main menu
    Then Sort dialog pops up.
    When Select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    Then 
    When Re-open document and select the data and click Data-)Sort again
    Then 
    When In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
    Then Verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step 7 descending
    When Click Data-)Sort
    Then Verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step 7 descending then sorted by selected item in step 8 descending
    When Undo * Redo
    Then Work correctly
    When Save and close document
    Then 
    When Reopen document
    Then Verify data sort is not lost

  Scenario: Check OOXML(MS Word) support with feature Cross reference(heading)
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(NumberedItem)
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Validate chart high contrast schema is inherited
    Given Go to Control Panel -) Accessibility Options and set high contrast
    When New a sc document and create some data
    Then Using the data create a chart
    And Check Bubble chart icon inherit high contrast scheme
    When Double click the chart and enter edit mode
    Then 
    When Random select a chart element and right click mouse
    Then Check context menu inherit high contrast scheme
    When Check the sensitive toolbar
    Then It can inherit current high contrast scheme
    When Repeat steps 3-5
    Then 
    When Repeat steps 3-5
    Then 

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (chart)
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Character scale
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS PowerPoint) support with feature Complementary Color Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Verify horizontal alignment in text and cell properties
    Given New a spreadsheet
    When Input texts into a cell, then select the cell
    Then Enter Text and Cell Properties dialog
    And Select an option from Horizontal list
    When Click OK button
    Then Contents in cell are horizontally aligned
    When Repeat steps 3 and 4 several times, try different horizontal options
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Check horizontal alignment in Text and Cell Properties dialog
    When Select an option from Horizontal list, then click OK button
    Then Contents in all cells in selected range are horizontally aligned
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then 
    When Re-open the file and check
    Then Applied horizontal alignments should be saved properly

  Scenario: Check OOXML(MS PowerPoint) support with feature Color Wave Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_50.pptx in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS PowerPoint) support with feature Crawl From Top Direction Effect Extrance Animation Effect
    Given Open the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
