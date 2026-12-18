# Csoport: 153
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: OOXML Animation and Text Direction Support

Scenario: Check OOXML MS PowerPoint support with Basic Emphasis Pulse Animation Effect in AOO
Given the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx is opened in MS PowerPoint 2007
When the animation is played by main menu or pressing F5
Then the animation effect is displayed
When the document is opened in AOO
Then it can be opened successfully
When it is played by main menu or pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Check OOXML MS Excel support with text direction in Cell Style in AOO
Given the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx is opened in MS Excel 2007
When the text direction attributes are checked
Then the display is noted
When the document is opened in AOO
Then it can be opened successfully
When the text direction attributes are checked
Then it displays the same between MS Excel and AOO Calc

Scenario: Test set text as object hyperlink and save to odt and doc formats
Given AOO is opened
When a new writer document is created
Then it is created successfully
When it is saved to odt, closed, and reopened to check the locale
Then the default language is en
When it is saved to doc, closed, and reopened to check the locale
Then the default language is en
When AOO is closed
Then it closes successfully
