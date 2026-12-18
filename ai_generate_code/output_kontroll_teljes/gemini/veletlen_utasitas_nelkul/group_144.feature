# Csoport: 144
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-107_PureText-Character_Color.html

Feature: TOC Cross Column and OOXML Support Verification

Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
Given I start AOO and open the sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as DOC format
Then the file is saved successfully
When I close the new saved DOC file and reopen it in AOO
Then the TOC result is the same as the original
When I reopen the new saved DOC file in MS Word 2003
Then the TOC displays correctly, the same as the original doc file in MS Word 2003
When I open the original sample file in AOO writer
Then the sample file is opened successfully
When I save it as ODT format
And I close and reopen the new saved ODT file in AOO
Then the TOC in AOO is the same as that in MS Word 2003

Scenario: Check OOXML support with feature Underline style in AOO
Given I have the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx
When I open the sample document in MS Word 2007
And I open it in AOO
Then it is opened successfully
And the character styles display the same between MS Word and AOO Writer

Scenario: Test set text character color and format persistence
Given I open AOO
When I create a new writer document
Then the document is created successfully
When I insert some text and set the character color
Then the color is set successfully
When I save to ODT, close and reopen to check the character color
Then the color matches the original setting
When I save to DOC, close and reopen to check the character color
Then the color matches the original setting
When I close AOO
Then the application closes successfully
