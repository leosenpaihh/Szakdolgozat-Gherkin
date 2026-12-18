# Csoport: 93
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1869_Comments_font_position.html

Feature: Spreadsheet Cell Formatting and OOXML Import Compatibility

  Scenario: Apply and modify percent number format to spreadsheet cells
    Given a new spreadsheet is created
    When I input a decimal into one cell and select the cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General as default
    And all other controls in the dialog should be grayed out
    When I change the category to Percent
    Then the category is changed, the default percent format is selected, and the preview updates properly
    When I click the OK button
    Then the default percent format should be applied properly
    When I repeat the formatting steps several times and select other options in the Format list
    Then the specific percent format should be applied properly
    When I input a decimal into another cell and repeat the formatting steps
    Then the specific percent format should be applied properly
    When I select both cells and enter the Format Cells dialog Numbers tab
    Then the category should be General when the percent formats of the two cells are different
    When I change the category to Percent, specify a format, and click OK
    Then the specific percent format should be applied to the selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I reopen the file
    Then the file should be saved properly

  Scenario: Verify OOXML shape entrance animation out direction circle shape effect
    Given the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx is opened in MS PowerPoint 2007 and played
    When I open the sample document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify OOXML comments font position support
    Given the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx are opened in MS Word 2007
    When I open the sample documents in AOO
    Then they can be opened successfully
    When I check the font position of text in comments
    Then it displays the same between MS Word and AOO Writer
