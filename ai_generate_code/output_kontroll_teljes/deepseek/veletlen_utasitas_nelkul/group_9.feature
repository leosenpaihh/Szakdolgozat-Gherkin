# Csoport: 9
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1935_Animation-Extrance-Appear_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html

Feature: AOOTest-327 Meta character for Excel wildcard COUNTIF 2

  Scenario: Verify Excel wildcard formulas and file conversion
    Given Launch application
    Then AOO launched successfully
    When Open excel sample file 'wildcard_countif.xls' with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result
    When Edit and save as Excel file, then open the sample file in excel
    Then Operation successfully
    When Open this excel file in AOO and save as ODS file, then load it in symphony
    Then Not support for now
    When Open this ods file in AOO and save as Excel file again, then load it in excel
    Then File should be saved successfully and no change when load it in excel

Feature: AOOTest-795 AutoText - Auto Text button context menu

  Scenario: Verify the basic function of Auto Text
    Given New a SW
    When Select menu Edit->Auto Text
    Then The Auto Text dialog pops up
    When Select a Category in the list, click Auto Text button
    Then The context menu is
    When Select an Auto Text entry in the list, click Auto Text button
    Then The context menu is
    When Switch between Category and Auto Text entry, check the context menu of Auto Text button
    Then The context menu is correct

Feature: AOOTest-252 Graphic bullet Export Option Alignment Baseline

  Scenario: Verify graphic bullets can be exported correctly into MS Word 2003 format
    Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs, then use promote from toolbar to set these paragraphs at different level at least 4 levels
    Then The document, paragraphs, bullets can be successfully created
    When Select paragraphs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets and switch to graphic tab
    Then Different graphic bullets are correctly applied to paragraphs at different level
    When Go to one paragraph at level 2, insert a new paragraph between two paragraphs which have level 2 graphic bullets
    Then bullet will be added automatically beyond this text
    When Select level 3 graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select level 4 graphic bullet and delete it
    Then can delete successfully
    When Promote 2 times on level 2 graphic bullet from toolbar 'Promote' Demote 2 times on level 4 graphic bullet from toolbar 'Demote'
    Then level 2 graphic bullets will be same with level 4 graphic bullets, level 4 graphic bullets will be same with level 2 graphic bullets
    When undo all previous steps, then redo all previous steps
    Then undo\redo ok
    When Save the sample file to *.odt format then reload then save to *.doc format, then reload again
    Then Both the two formats can be opened and all graphic bullet display well
    When close the sample file and reopen it with MS word 2003
    Then can reopen it and all graphic bullet display well

Feature: AOOTest-175 PureText Font Size

  Background:
    Given open AOO

  Scenario: Test set font size and persistence across formats
    Given new a writer document
    Then new successfully
    When input some text, and set font size for the text
    Then setting successfully
    When save to odt, close and reopen to check the font size
    Then same with setting in step 2
    When save to doc, close and reopen to check the font size
    Then same with setting in step 2
    When close AOO
    Then close successfully

Feature: AOOTest-340 Sort Options Case sensitive

  Scenario: Verify case sensitive sorting
    Given Launch application then create a sc document
    When In one column input some words which the first letter is upper-case and lower-case
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and case sensitively
    When Undo Redo for several times
    Then Work correctly
    When Save and close document
    When Reopen document
    Then Verify data sort is not lost

Feature: AOOTest-1847 Animation Emphasis Basic Grow Shrink Vertical Direction Tiny Amount Effect

  Scenario: Check OOXML support with Grow/Shrink Vertical Direction Tiny Amount Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx from svn in MS PowerPoint 2007, Play it by main menu or press F5 and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: AOOTest-1935 Animation Entrance Appear Effect

  Scenario: Check OOXML support with Appear Effect Entrance Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx from svn in MS PowerPoint 2007, Play it by main menu or press F5 and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: AOOTest-335 1M Rows Sort Criteria Sort third by

  Scenario: Verify sorting with multiple sort criteria
    Given Launch application then create a sc document
    When Input some data then click Data->Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then Verify data is sorted by the selected item ascending
    When Undo Redo for several times
    Then Work correctly
    When Save and close document
    When Re-open document and select the data and click Data->Sort again
    When In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
    Then Verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step 7 descending
    When Click Data->Sort
    Then Verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step 7 descending then sorted by selected item in step 8 descending
    When Undo Redo
    Then Work correctly
    When Save and close document
    When Reopen document
    Then Verify data sort is not lost
