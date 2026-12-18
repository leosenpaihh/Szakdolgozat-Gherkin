# Csoport: 93
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1869_Comments_font_position.html

Feature: Cell Properties and Animation Effect Verification

Background:
  Given I have a valid apache.org account to access sample documents

Scenario: Verify text cell properties can be applied/modified properly - numbers - percent
  Given I open a new spreadsheet
  Then a new spreadsheet is created
  When I input a decimal into one cell, then select the cell
  When I enter 'Format Cells' dialog and activate Numbers tab
  Then the category should be General as default
  When I change category to Percent
  Then the category is changed, default percent format is selected, and preview in the preview field should update properly
  When I click OK button
  Then the default percent format should be applied properly
  When I repeat steps 3 to 5 several times, select some other options in the Format list
  Then specific percent format should be applied properly
  When I input a decimal into another cell, then repeat steps 3 to 5
  Then the specific percent format should be applied properly
  Given I select the two cells mentioned in previous steps
  When I enter 'Format Cells' dialog and activate Numbers tab
  Then the category should be General, once percent formats of two cells are different
  When I change category to Percent, specify a format, then click OK button
  Then specific percent format should be applied to selected cells
  When I undo several times, then redo several times
  Then undo and redo should perform properly
  When I save and close the file
  Then the file should be saved properly
  When I open the file
  Then the file should be opened successfully

Scenario: Check OOXML support with Shape Out Direction Circle Shape Effect Extrance Animation Effect
  Given I open the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx in MS PowerPoint 2007
  When I play it by main menu (or press F5)
  Then I see the animation effect
  When I open it in AOO
  Then it can be opened successfully
  When I play it by main menu (or press F5)
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Check OOXML support with Comments font position
  Given I open the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx in MS Word 2007
  When I check the font position of text in the comment in each document
  Then it displays the same between MS Word and AOO Writer
