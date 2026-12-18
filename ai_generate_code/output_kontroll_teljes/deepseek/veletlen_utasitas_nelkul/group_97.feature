# Csoport: 97
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html

Feature: OOXML support in AOO

Scenario: AOOTest-1849 Animation Emphasis Basic Grow Shrink Vertical Direction Huge Amount Effect
Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0140.pptx from svn is opened in MS PowerPoint 2007
When the sample document is played by main menu or pressing F5 in MS PowerPoint 2007
Then the animation effect is observed
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or pressing F5 in AOO Impress
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1972 Footnotes Endnotes StartAt
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
When the sample document is opened in AOO
Then it can be opened successfully
When the bookmark as cross reference is checked in step 1 and step 2
Then it displays the same between MS Word and AOO Writer

Scenario: AOOTest-1807 Font color
Given the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn is opened in MS Word 2007
When the sample document is opened in AOO
Then it can be opened successfully
When the character styles are checked in step 1 and step 2
Then it displays the same between MS Word and AOO Writer

Scenario: AOOTest-646 Writer Chart Title Format DLG Alignment
Given a new Text Document is created
When a chart with any type is created in the new created document
And the item via Main Menu Insert Titles is chosen
Then the dialog Titles show up correctly
When This case is input in the input field X axis in Secondary Axes
And the push button OK is pressed
Then the dialog closed correctly
When the new created title is picked up and right clicked on it
Then the context menu show up correctly
When the item Format Title is chosen
Then the dialog Secondary X Axis Title show up correctly
When the tab page Alignment is switched to
And 135 is input in the spin box Degrees
And the push button Reset is pressed
Then the modification in step 9 was dropped
When the check box Vertically stacked is checked
And the push button OK is pressed
Then the dialog Secondary X Axis Title closed correctly
When the item via Main Menu Format Format Selection is chosen
Then the Dialog Secondary X Axis Title should be show up correctly
When the push button Cancel is pressed
Then the dialog Secondary X Axis Title closed correctly

Scenario: AOOTest-1989 Animation Entrance Dissolve in Effect
Given the sample document FFCMS2007FFCSD_Animation_Dissolve0010.pptx from svn is opened in MS PowerPoint 2007
When the sample document is played by main menu or pressing F5 in MS PowerPoint 2007
Then the animation effect is observed
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or pressing F5 in AOO Impress
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1850 Animation Emphasis Basic Grow Shrink Vertical Direction Effect
Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0150.pptx from svn is opened in MS PowerPoint 2007
When the sample document is played by main menu or pressing F5 in MS PowerPoint 2007
Then the animation effect is observed
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or pressing F5 in AOO Impress
Then it displays the same between MS PowerPoint and AOO Impress
