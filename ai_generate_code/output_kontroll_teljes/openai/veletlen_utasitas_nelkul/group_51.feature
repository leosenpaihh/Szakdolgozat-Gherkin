# Csoport: 51
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: Check OOXML (MS Word) support in AOO

  Background: 
    Given I have an apache.org account to get a sample document

  Scenario: Bookmark Show or Not Show
    Given I open the sample document "MS2007FFCSW_Bookmark_Bookmark0000.docx" in MS Word 2007
    When I display the bookmark indicators by assigning a bookmark
    Then it can be opened successfully in AOO
    And the display of bookmarks in AOO is the same as in MS Word

  Scenario: Underline Style
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" in MS Word 2007
    Then it can be opened successfully in AOO
    And the display of character styles in AOO is the same as in MS Word
