# Csoport: 51
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with specific features in AOO
    When I open the sample document "<document>" in MS Word 2007
    Then I should see the bookmark indicators in accordance with the settings
    When I open the document in AOO
    Then it can be opened successfully
    And I check the display of features in MS Word and AOO
    Then they should display the same

  Examples:
    | document                                           |
    | MS2007FFCSW_Bookmark_Bookmark0000.docx           |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |
