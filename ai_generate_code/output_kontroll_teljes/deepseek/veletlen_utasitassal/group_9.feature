# Csoport: 9
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1935_Animation-Extrance-Appear_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html

Feature: Spreadsheet wildcard formulas in COUNTIF

  Scenario: Verify COUNTIF wildcard formulas and file compatibility
    Given AOO is launched successfully
    When the sample file "wildcard_countif.xls" is opened with AOO
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', and '~' work correctly as expected
    When the file is edited and saved as an Excel file, then opened in Excel
    Then the operation succeeds
    When the Excel file is opened in AOO and saved as an ODS file, then loaded in Symphony
    Then it is not supported for now
    When the ODS file is opened in AOO and saved as an Excel file again, then loaded in Excel
    Then the file is saved successfully and shows no change when loaded in Excel


Feature: AutoText button context menu

  Scenario Outline: Verify the AutoText button context menu behavior
    Given a new Writer document is created
    When the menu Edit -> Auto Text is selected
    Then the Auto Text dialog pops up
    When a Category is selected in the list and the Auto Text button is clicked
    Then the context menu is displayed
    When an Auto Text entry is selected in the list and the Auto Text button is clicked
    Then the context menu is displayed
    When switching between Category and Auto Text entry and checking the Auto Text button context menu
    Then the context menu is correct

    Examples:
      | Action |
      | Verify the basic function of Auto Text |


Feature: Graphic bullet export to MS Word 2003 format

  Scenario: Verify graphic bullets are exported correctly to MS Word 2003 format
    Given a new Writer document is created with several paragraphs
    When bullets are applied from the toolbar "Bullets On/Off" and promoted to at least 4 levels
    Then the document, paragraphs, and bullets are created successfully
    When paragraphs at different levels are changed to different graphic bullets via right-click -> Numbering/Bullets -> graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When a new paragraph is inserted between two level 2 paragraphs with graphic bullets
    Then a bullet is added automatically beyond this text
    When a level 3 graphic bullet is modified to another format
    Then it can be modified successfully
    When a level 4 graphic bullet is deleted
    Then it can be deleted successfully
    When promoting twice on a level 2 graphic bullet and demoting twice on a level 4 graphic bullet
    Then level 2 graphic bullets match level 4 graphic bullets and level 4 graphic bullets match level 2 graphic bullets
    When all previous steps are undone and then redone
    Then undo/redo works correctly
    When the sample file is saved to *.odt, reloaded, saved to *.doc, and reloaded again
    Then both formats open and all graphic bullets display well
    When the sample file is closed and reopened with MS Word 2003
    Then it reopens and all graphic bullets display well


Feature: Pure text font size

  Scenario: Verify font size setting and persistence across formats
    Given AOO is open
    When a new Writer document is created
    Then it is created successfully
    When some text is input and the font size is set for the text
    Then the setting succeeds
    When the file is saved to odt, closed, and reopened to check the font size
    Then the font size is the same as set in step 2
    When the file is saved to doc, closed, and reopened to check the font size
    Then the font size is the same as set in step 2
    When AOO is closed
    Then it closes successfully


Feature: Sort options case sensitive

  Scenario: Verify case sensitive sorting in Calc
    Given the application is launched and a spreadsheet document is created
    When words with upper-case and lower-case first letters are entered in one column
    Then the Sort dialog pops up
    When an item is selected in 'Sort by' and 'Ascending' is chosen
    Then data is sorted by the selected item ascending and case sensitively
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost


Feature: OOXML animation Grow/Shrink Vertical Tiny Amount emphasis effect

  Scenario: Verify Grow/Shrink Vertical Tiny Amount emphasis animation effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx is opened in MS PowerPoint 2007 and played to observe the animation effect
    When the sample document is opened in AOO
    Then it opens successfully
    When it is played by main menu or F5
    Then it displays the same in MS PowerPoint and AOO Impress


Feature: OOXML animation Appear entrance effect

  Scenario: Verify Appear entrance animation effect
    Given the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx is opened in MS PowerPoint 2007 and played to observe the animation effect
    When the sample document is opened in AOO
    Then it opens successfully
    When it is played by main menu or F5
    Then it displays the same in MS PowerPoint and AOO Impress


Feature: Sort criteria with multiple sort keys

  Scenario: Verify sorting by multiple criteria in Calc
    Given the application is launched and a spreadsheet document is created
    When some data is input and Data -> Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in 'Sort by', 'Ascending' is chosen, and OK is clicked
    Then data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened, the data is selected, and Data -> Sort is clicked again
    When another item is changed in 'Then by', 'Descending' is chosen, and OK is clicked
    Then data is sorted first by the item from step 3 ascending, then by the item from step 7 descending
    When Data -> Sort is clicked
    Then data is sorted first by the item from step 3 ascending, then by the item from step 7 descending, then by the item from step 8 descending
    When Undo and Redo are performed
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the data sort is not lost
