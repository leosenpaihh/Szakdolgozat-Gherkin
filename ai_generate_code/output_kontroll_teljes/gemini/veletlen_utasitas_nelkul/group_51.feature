# Csoport: 51
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: OOXML Compatibility Support

  Scenario: Verify Bookmark display in AOO Writer
    Given I have an apache.org account
    When I open the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx in MS Word 2007
    And I display the bookmark indicators as brackets or I-beams
    And I open the same document in AOO Writer
    Then the document should open successfully
    And the bookmark display in AOO Writer should match the display in MS Word 2007

  Scenario: Verify Character Style display in AOO Writer
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully
    And the character styles should display the same between MS Word and AOO Writer
