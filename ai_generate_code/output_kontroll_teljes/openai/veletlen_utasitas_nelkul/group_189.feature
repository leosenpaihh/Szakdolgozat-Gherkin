# Csoport: 189
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html
# Teszt: AOOTest-93_Table-Background_color.html

Feature: OOXML support in AOO

  Background: 
    Given a valid apache.org account to access sample documents

  Scenario: Check OOXML (MS Word) support with feature Underline style
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And the character styles in step 1 and step 2 should display the same between MS Word and AOO Writer

  Scenario: Check OOXML (MS Word) support with feature Columns (two and left)
    Given I open the sample document "FFCMS2007FFCSW_Columns_paragraph0000.docx" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And the column presets in step 1 and step 2 should display the same between MS Word and AOO Writer

  Scenario: Check OOXML (MS PowerPoint) support with feature Checkerboard Down Direction Effect Extrance Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_Checkerboard0020.pptx" in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I should see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    And it should display the same between MS PowerPoint and AOO Impress

  Scenario: Verify text and cell properties can be applied/modified properly - alignment - Asian layout mode
    Given I create a new spreadsheet
    When I check on "Show UI elements for East Asian writings" in Tools -> Options -> Language Settings -> Languages
    And I input some contents into some cells and select the cells
    And I enter the 'Format Cells' dialog and activate the Alignment tab page
    And I click on Vertically stacked several times
    Then the state of Vertically stacked changes between 'Checked' and 'Unchecked'
    And Text degrees and Reference edge are disabled when Vertically stacked is checked
    When I check on Vertically stacked and click OK button
    Then texts in selected cells should be vertically stacked
    And I select some cells and enter Text and Cell Properties dialog and activate Alignment tab page
    And I click on Asian layout mode several times
    Then the state of Asian layout mode changes between 'Checked' and 'Unchecked'
    When I check on Asian layout mode and click OK button
    Then texts in selected cells should display properly
    And I select all cells and check Asian layout mode in 'Format Cells' dialog
    Then the state of Asian layout mode should be 'Don't care' if there are more than one states in selected cells
    When I click on Asian layout mode several times
    Then the state of Asian layout mode changes among 'Checked', 'Unchecked' and 'Don't care'
    When I set Asian layout mode as 'Don't care' and click OK button
    Then cells in selected range should keep original state respectively
    When I repeat steps and set Vertically stacked as 'Unchecked' and click OK button
    Then none cell in selected range should be in Asian layout mode
    When I repeat steps and set Vertically stacked as 'Checked' and click OK button
    Then all cells in selected range should be in Asian layout mode
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I reopen the file and check
    Then the vertically stacked states should be saved properly

  Scenario: Verify Table of Contents with custom and built-in heading styles
    Given I start AOO and open the sample file
    Then the sample file should be opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then TOC in AOO should be the same as that in MS Word 2003
    When I save it as DOC format
    Then it should save successfully
    When I close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then the same result as corresponding steps should occur
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file should be opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then TOC in AOO should be the same as that in MS Word 2003
    When I repeat above steps for other attached sample files
    Then the result should be the same

  Scenario: Test table row/column insertion and deletion
    Given I open AOO
    When I insert a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    When I insert 2 rows and 4 columns
    Then 2 rows and 4 columns can be inserted successfully, row count should change to 7 and column count should change to 8
    When I delete 3 rows and 2 columns
    Then I can delete row and column successfully, row count should change to 4 and column count should change to 6
    When I close AOO
    Then I can close AOO successfully

  Scenario: Test table background color setting
    Given I open AOO
    When I create a new writer document
    Then the new document should be created successfully
    When I insert a table and set the table background color
    Then the table background color should be set successfully
    When I save to ODT, close and reopen, and check the table background
    Then the table background color should be the same as in step 2
    When I close AOO
    Then I should close successfully
