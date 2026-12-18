# Csoport: 45
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-96_Table-RepeatHeading.html

Feature: OOXML and Font/Table Features in AOO

Scenario: AOOTest-1839 Animation Emphasis Basic Color Pluse Effect
  Given an Apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSD_Animation_Flicker0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) is opened in MS PowerPoint 2007
  And it is played by main menu or pressing F5 in MS PowerPoint 2007
  Then the animation effect is observed as shown in the attached screenshot FFCMS2007FFCSD_Animation_Flicker0010.png
  When the sample document is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or pressing F5 in AOO Impress
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1961 Footnotes Endnotes Chart
  Given an Apache.org account is available to get the sample document
  When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) is opened in MS Word 2007
  Then the display is observed as shown in the attached screenshot MS2007FFCSW_CrossReference_Bookmark0000.jpg
  When the sample document is opened in AOO
  Then it can be opened successfully
  When the bookmark as cross reference in step 1 and step 2 is checked
  Then the display in step 2 is the same with the display in step 1
  And it displays the same between MS Word and AOO Writer

Scenario: AOOTest-167 PureText FontName
  Given open AOO
  When a new text document is created
  Then it is created successfully
  When some text is input, some is selected, and the font name is set as Times New Roman
  Then the setting is successful
  When step 2 is repeated for 18 times and the font name is set as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
  Then the setting is successful
  When the document is saved to odt, closed, and reopened to check the fontname of text
  Then the fontname is the same with the setting in step 2 and step 3
  When the document is saved to doc, closed, and reopened to check the fontname
  Then the fontname is the same with the setting in step 2 and step 3
  When AOO is closed
  Then it is closed successfully

Scenario: AOOTest-96 Table RepeatHeading
  Given open AOO
  When a new writer document is created
  Then it is created successfully
  When a table is inserted and the table first row is set as repeating heading
  Then it is set successfully
  When the document is saved to odt, closed, and reopened to check the table heading
  Then the table first row is repeat heading as in step 2
  When AOO is closed
  Then it is closed successfully
