# Csoport: 30
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1829_Column_with_chart.html

Feature: Apache OpenOffice Functionality Validation

  Scenario: AOOTest-324 Core Function Filter - Standard Filter Copy Result To
    Given a spreadsheet document is created
    When I create data in range A1:C24 with the following values:
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
    Then the standard filter should copy results to the specified range

  Scenario Outline: AOOTest-1950 and AOOTest-1829 Cross Platform Compatibility
    Given I have access to the sample document at <url>
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully
    And the display in AOO should match the display in MS Word 2007

    Examples:
      | test_id       | url                                                                                                                                    |
      | AOOTest-1950  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | AOOTest-1829  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |
