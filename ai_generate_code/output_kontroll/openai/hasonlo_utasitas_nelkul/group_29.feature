# Csoport: 29
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-1770_Border.html

Feature: OOXML(MS Excel) support in AOO

  Background: 
    Given I have an apache.org account to access sample documents

  Scenario: Check text shrink to fit feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the Cell A1, B1, C1's text in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check cell merge feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_CellMerge.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the cell merge attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check number feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_Number.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the number attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check font feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_Font.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the font attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check fill feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_Fill.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the fill attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check text wrapping feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_TextWrapping.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the Cell's text wrapping in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check text direction feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_TextDirection.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the text direction attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check alignment feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_Alignment.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the following alignment attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check border feature in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_Border.xlsx" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the following border attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc
