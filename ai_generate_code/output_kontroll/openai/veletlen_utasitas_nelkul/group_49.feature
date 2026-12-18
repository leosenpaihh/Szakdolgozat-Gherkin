# Csoport: 49
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
# Teszt: AOOTest-1772_Cell_Merge.html

Feature: AOO OOXML Support Testing

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario: Check OOXML support for Grow with Color Basic Emphasis Animation Effect in AOO
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_55.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When the user plays the presentation by main menu or presses F5
    Then the animation effect should be displayed as shown in the attached screenshot "FFCMS2007FFCSD_Animation_55.png"
    Given the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays it by main menu or presses F5
    Then it should display the same animation effect as in MS PowerPoint

  Scenario: Check OOXML support for cell merge in Cell Style in AOO
    Given the user opens the sample document "MS2007FFCSC_CellStyle_CellMerge.xlsx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/" in MS Excel 2007
    Then the document should be displayed as shown in the attached screenshot "MS2007FFCSC_CellStyle_CellMerge.jpg"
    Given the user opens the same document in AOO
    Then it can be opened successfully
    When the user checks the cell merge attributes in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1
