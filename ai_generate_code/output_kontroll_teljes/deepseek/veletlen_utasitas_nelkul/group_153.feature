# Csoport: 153
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: OOXML and Hyperlink Support in AOO

Scenario: Check OOXML MS PowerPoint support with Pluse Basic Emphasis Animation Effect in AOO
Given Need apache.org account to get sample document
When Open the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached screenshot:FFCMS2007FFCSD_Animation_FlashBulb0010.avi)
And Open it in AOO
Then It can be opened successfully
When Play it by main menu(or press F5)
Then It displays same between MS PowerPoint and AOO Impress

Scenario: Check OOXML MS Excel support with feature text direction in Cell Style in AOO
Given Need apache.org account to get sample document
When Open the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_TextDirection.jpg)
And Open it in AOO
Then It can be opened successfully
When Check the text direction attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
Then It displays same between MS Excel and AOO Calc

Scenario: Test set text as object hyperlink and check after save and reopen
Given open AOO
When new a writer document
Then new successfully
When save to odt,close and reopen to check the locale:
Then default launge:en
When save to doc,close and reopen to check the locale:
Then default language:en
When close AOO
