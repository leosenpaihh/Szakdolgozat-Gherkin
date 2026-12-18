# Csoport: 144
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-107_PureText-Character_Color.html

Feature: TOC and character formatting support in AOO

Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
  Given AOO is started and the sample file is opened
  Then the sample file is opened successfully
  When the TOC on the first page is checked and compared with MS Word 2003
  Then the TOC in AOO is the same as that in MS Word 2003
  When the file is saved as DOC format
  Then save as is successful
  When the new saved DOC file is closed and steps 1 and 2 are repeated in AOO
  Then the same result as the corresponding steps is observed
  When the new saved DOC file is reopened in MS Word 2003
  Then the TOC displays well and is the same as the original doc file in MS Word 2003
  When the original sample file is opened in AOO Writer
  Then the sample file is opened successfully
  When the file is saved as ODT format, closed and reopened in AOO
  Then the TOC in AOO is the same as that in MS Word 2003

Scenario: Check OOXML MS Word support with feature Underline style in AOO
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
  And the sample document is opened in AOO
  Then it can be opened successfully
  When the character styles from step 1 and step 2 are checked to see if the display in step 2 is the same as the display in step 1
  Then it displays the same between MS Word and AOO Writer

Scenario: Test text character color and verify after saving to ODT and DOC
  Given AOO is opened
  When a new writer document is created
  Then the new document is created successfully
  When some text is inserted and character color is set
  Then the setting is successful
  When the document is saved to ODT, closed and reopened to check the character color
  Then the character color is the same as in step 2
  When the document is saved to DOC, closed and reopened to check the character color
  Then the character color is the same as in step 2
  When AOO is closed
  Then AOO is closed successfully
