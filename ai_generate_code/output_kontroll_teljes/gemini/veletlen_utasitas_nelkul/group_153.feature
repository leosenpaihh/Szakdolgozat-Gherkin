# Csoport: 153
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: OOXML and Document Formatting Support

Scenario: Check OOXML MS PowerPoint support with Pulse Basic Emphasis Animation Effect
  Given I have access to the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx from the Apache SVN repository
  When I open the document in AOO Impress
  Then it should open successfully
  And playing the animation should display the same effect as in MS PowerPoint 2007

Scenario: Check OOXML MS Excel support with text direction in Cell Style
  Given I have access to the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx from the Apache SVN repository
  When I open the document in AOO Calc
  Then it should open successfully
  And the text direction attributes should match the display in MS Excel 2007

Scenario: Test setting pure text as an object hyperlink in Writer
  Given I have opened AOO
  When I create a new writer document
  And I save it as an ODT file, close, and reopen it
  Then the pure text hyperlink should be preserved
  And I save it as a DOC file, close, and reopen it
  Then the pure text hyperlink should be preserved
  And I close AOO
