# Csoport: 51
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: OOXML document compatibility support

  Scenario Outline: Verify document feature display consistency between MS Word and AOO
    Given I have access to a sample document from the Apache SVN repository
    When I open the document <filename> in MS Word 2007
    And I note the display of <feature_name>
    And I open the same document in AOO Writer
    Then the document should open successfully
    And the display of <feature_name> in AOO Writer should match the display in MS Word 2007

    Examples:
      | filename                                | feature_name        |
      | MS2007FFCSW_Bookmark_Bookmark0000.docx  | bookmark indicators |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | character styles    |
