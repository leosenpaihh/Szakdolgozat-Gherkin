# Csoport: 93
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1869_Comments_font_position.html

Feature: Extend Text Cell Properties Numbers Percent

Scenario: Verify text cell properties can be applied and modified properly for numbers percent
Given a new spreadsheet is created
When a decimal is input into one cell and the cell is selected
And the Format Cells dialog is opened and the Numbers tab is activated
Then the category should be General as default
When the category is changed to Percent
Then the category is changed and the default percent format is selected and the preview in the preview field should update properly
When the OK button is clicked
Then the default percent format should be applied properly
When steps 3 to 5 are repeated several times and some other options in the Format list are selected
Then the specific percent format should be applied properly
When a decimal is input into another cell and steps 3 to 5 are repeated
Then the specific percent format should be applied properly
When the two cells mentioned in steps 2 and 7 are selected
And the Format Cells dialog is opened and the Numbers tab is activated
Then the category should be General once percent formats of two cells are different
When the category is changed to Percent and a format is specified and the OK button is clicked
Then the specific percent format should be applied to the selected cells
When undo is performed several times and redo is performed several times
Then undo and redo should perform properly
When the file is saved and closed
And the file is opened
Then the file should be saved properly

Feature: Animation Entrance Shape Out Direction Circle Shape Effect

Scenario: Check OOXML MS PowerPoint support with feature Shape Out Direction Circle Shape Effect Entrance Animation Effect in AOO
Given the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx is opened in MS PowerPoint 2007 and played by main menu or pressing F5 and the animation effect is observed
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

Feature: Comments Font Position

Scenario: Check OOXML MS Word support with feature Comments font position in AOO
Given the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx are opened in MS Word 2007
When the sample documents are opened in AOO
Then they can be opened successfully
When the font position of text in comment in step 1 and step 2 is checked
Then it displays the same between MS Word and AOO Writer
