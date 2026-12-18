# Csoport: 49
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
# Teszt: AOOTest-1772_Cell_Merge.html

Feature: OOXML Support in AOO

  Background: 
    Given an Apache.org account to access sample documents

  Scenario Outline: Check OOXML support for a feature
    Given I open the sample document "<document>" in "<application>"
    When I play it from the main menu or press F5
    Then I should see the same display between "<application>" and AOO "<app_type>"

    Examples:
      | document                                                            | application           | app_type |
      | FFCMS2007FFCSD_Animation_55.pptx                                   | MS PowerPoint 2007    | Impress  |
      | MS2007FFCSC_CellStyle_CellMerge.xlsx                                | MS Excel 2007         | Calc    |

  Scenario: Animation Effect in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_55.pptx" in MS PowerPoint 2007
    When I play it from the main menu or press F5
    Then I should see the same animation effect as displayed in AOO Impress

  Scenario: Cell Merge in AOO
    Given I open the sample document "MS2007FFCSC_CellStyle_CellMerge.xlsx" in MS Excel 2007
    When I check the cell merge attributes in step 1 and step 2
    Then I should see the same display in step 2 as in step 1 in AOO Calc
