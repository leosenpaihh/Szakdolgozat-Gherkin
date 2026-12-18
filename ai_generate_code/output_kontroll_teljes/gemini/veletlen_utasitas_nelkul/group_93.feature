# Csoport: 93
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1869_Comments_font_position.html

Feature: Extend Text Cell Properties Numbers Percent

  Scenario: Verify that text cell properties can be applied or modified for numbers as percent
    Given a new spreadsheet is created
    When I input a decimal into a cell and select it
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General as default
    When I change the category to Percent
    Then the category is changed and the default percent format is selected and preview updates properly
    When I click the OK button
    Then the default percent format should be applied properly
    When I repeat the process of changing the category to Percent and selecting other options
    Then the specific percent format should be applied properly
    When I input a decimal into another cell and repeat the process of applying a percent format
    And I select both cells
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General
    When I change the category to Percent and specify a format and click the OK button
    Then the specific percent format should be applied to the selected cells
    When I perform undo and redo operations several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

Feature: OOXML Animation Entrance Shape Out Direction Circle Shape Effect support

  Scenario: Check OOXML MS PowerPoint support for Shape Out Direction Circle Shape Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx exists
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: OOXML Comments font position support

  Scenario: Check OOXML MS Word support for Comments font position in AOO
    Given the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx exist
    When I open them in AOO
    Then they can be opened successfully
    And the font position of text in comments displays the same between MS Word and AOO Writer
