# Csoport: 43
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html

Feature: Miscellaneous Usability Enhancements - Height of Pull-down Lists Text Properties

Scenario: Verify height of pull-down lists in Format Cells dialog and Text Properties sidebar
Given a new spreadsheet document is created
And the option for Asian language support is enabled
When the user inputs some text and opens the Format Cells dialog
Then switching to the Font tab page, the height of the two Font pull-down lists should be 7 rows
And switching to the Font tab page, the height of the two Size pull-down lists should be 7 rows
And switching to the Font tab page, the height of the two Language pull-down lists should be 7 rows
And switching to the Font Effects tab page, the height of the Underlining pull-down list should be 7 rows
And repeating the same checks with the Text Properties sidebar
Then all pull-down lists should have the correct height and scroll bar settings

Feature: OOXML Animation Support - Entrance Flip Effect

Scenario: Verify Flip Effect entrance animation from MS PowerPoint 2007 in AOO Impress
Given the user has the sample document FFCMS2007FFCSD_Animation_Flip0010.pptx obtained from the Apache SVN test data repository
And the animation effect is verified to play correctly in MS PowerPoint 2007
When the user opens the sample document in AOO
Then the document opens successfully
When the user plays the animation by pressing F5 or using the main menu
Then the animation displays the same in MS PowerPoint and AOO Impress

Feature: OOXML Animation Support - Basic Lighten Emphasis Effect

Scenario: Verify Lighten Basic Emphasis animation from MS PowerPoint 2007 in AOO Impress
Given the user has the sample document FFCMS2007FFCSD_Animation_Lighten0010.pptx obtained from the Apache SVN test data repository
And the animation effect is verified to play correctly in MS PowerPoint 2007
When the user opens the sample document in AOO
Then the document opens successfully
When the user plays the animation by pressing F5 or using the main menu
Then the animation displays the same in MS PowerPoint and AOO Impress

Feature: TOC Settings - Built-in Format from Template

Scenario: Verify Built-in TOC styles from template match MS Word 2003
Given the sample TOC document is opened in AOO
When the user checks the TOC on the first page
Then the TOC in AOO should look the same as in MS Word 2003
And Ctrl+Click on a TOC entry should jump to the corresponding main content
When the user updates the TOC
Then the TOC after update should be the same as before update
