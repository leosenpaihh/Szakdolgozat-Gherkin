# Csoport: 40
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html

Feature: Apply Bullets and Numbering in AOO

  Background:
    Given the AOO application is opened

  Scenario: Apply Bullets from menu
    When I create a new text document
    And I input some paragraphs
    And I move the cursor to one paragraph and select Format > Bullets and Numbering > Bullets tab
    Then the Bullets style is applied to the paragraph
    When I reopen the Bullets and Numbering dialog and select another style, then click OK
    Then the new Bullets style is applied to the paragraph
    When I select multiple paragraphs and apply Bullets
    Then the Bullets style is applied to the paragraphs
    When I apply different Bullets to other paragraphs
    Then the Bullets styles are applied to the paragraphs

Feature: Test Emphasis Animation Effect in AOO

  Background:
    Given the necessary document for testing is accessible

  Scenario: Check OOXML support with Blast Basic Emphasis Animation Effect
    When I open the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx in MS PowerPoint 2007
    And I play it by the main menu or press F5
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Export Graphic Bullets to MS Word

  Background:
    Given the AOO application is opened with the appropriate sample file

  Scenario: Export multilevel graphic bullets correctly to MS Word 2003
    When I open the sample file with AOO
    Then I can open it and all bullets display well
    When I go to page 6 and insert some text between two lines of text with different level graphic bullets
    Then the bullet will be added automatically beyond this text
    When I select some different level graphic bullets and modify them to another format
    Then I can modify it successfully
    When I select some different level graphic bullets and delete them
    Then I can delete them successfully
    When I undo all previous steps and then redo all previous steps
    Then undo and redo should be successful
    When I save the sample file in *.doc type and then reopen it with AOO
    Then I can reopen it and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well

Feature: Validate Text Cell Properties in AOO

  Background:
    Given a new spreadsheet is created

  Scenario: Apply and modify number format codes properly
    When I enter a decimal into one cell, then select the cell
    When I enter 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General as default and the Format code field is disabled
    When I change the category
    Then the category is changed, default format in format list is selected, and related format code displays in Format code field
    When I enter my format code including specific colors into Format code field
    Then the customized format code is entered, and the preview should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one, and click the Add button
    Then the new format is added into the format list of the related category
    When I click the OK button
    Then the new format should be properly applied
    When I repeat the process several times
    Then the same applies
    When I enter a decimal into one cell and then select the cell
    When I apply a customized format via dialog
    Then the specific format should be properly applied
    When I repeat the last two steps several times
    Then the same applies
    When I undo several times and then redo several times
    Then undo and redo should perform properly and customized format codes should not be removed
    When I save and close the file
    When I open the file
    Then the file should be saved properly

Feature: Custom Sort Order in AOO

  Background:
    Given a new spreadsheet document is created

  Scenario: Test custom sort order predefined in preferences
    When I input data into cells for example red yellow blue green white black
    And I select the cell range
    And I click Tools > Options > OpenOffice.org Spreadsheet > Sort Lists
    And I click the Copy button
    Then the color list is copied to the Lists field
    And I click OK to close Preferences
    When I launch the application and create a new document
    Then I input some data
    And the Sort dialog pops up
    When I select an item in the 'Sort by' list and choose 'Ascending'
    Then I verify data is sorted by the selected item ascending in alphabet order
    When I undo and redo several times
    Then it works correctly
    When I copy the original data to another sheet
    When I select an item in the 'Sort by' list and choose 'Ascending'
    Then I verify data is sorted by the selected item ascending in custom order
    When I undo and redo several times
    Then it works correctly
    When I save and close the document
    When I reopen the document
    Then I verify data sort is not lost
