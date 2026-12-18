# Csoport: 80
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1810_Font_size.html

Feature: OOXML MS PowerPoint and MS Word feature support in AOO

Scenario: AOOTest-1952 Animation Entrance Center Revolve Effect
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx is opened from svn in MS PowerPoint 2007
  And it is played by main menu or by pressing F5
  Then the animation effect is displayed as in the attached FFCMS2007FFCSD_Animation_CenterRevolve0010.avi
  When the sample document is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or by pressing F5
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-1810 Font size
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx is opened from svn in MS Word 2007
  Then the display is as in the attached screenshot FFCMS2007FFCSW_CharacterStyle_FontSize0000.jpg
  When the sample document is opened in AOO
  Then it can be opened successfully
  When the character styles from step 1 and step 2 are checked
  Then the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer
