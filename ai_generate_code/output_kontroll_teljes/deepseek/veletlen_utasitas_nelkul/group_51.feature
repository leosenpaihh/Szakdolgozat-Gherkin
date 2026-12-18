# Csoport: 51
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: OOXML MS Word support in AOO

  Scenario: AOOTest-1769 Bookmarks Show or Not Show
    Given a sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from svn
    When the sample document is opened in MS Word 2007
    And the bookmark indicators are displayed by following the setting
    And the sample document is opened in AOO
    Then it can be opened successfully
    And the bookmarks display in AOO Writer is the same as the display in MS Word

  Scenario: AOOTest-1828 Column maxValue
    Given a sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles display in AOO Writer is the same as the display in MS Word
