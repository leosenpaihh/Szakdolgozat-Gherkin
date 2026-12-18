# Csoport: 62
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Height of Pull Down Lists in Text and Cell Properties

  Background:
    Given a new spreadsheet document

  Scenario Outline: Check the height of pull down lists
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                  | expected_result                                      |
      | "Enabled 'Aisan languages support'."                                                   | "The height of the 2 pull down lists is 7 row；"   |
      | "Open the 'Format Cells' dialog."                                                      | ""                                                  |
      | "Switch to 'Font' tab page, check the 2 'Font' pull down lists."                     | "The height of the 2 pull down lists is 7 row；"   |
      | "Check the 2 'Size' pull down lists."                                                  | "The height of the 2 pull down lists is 7 row；"   |
      | "Check the 2 'Language' pull down lists."                                              | "The first language height of the pull down lists is 7 row；" |
      | "Switch to 'Font Effects' tab page, check 'Underlining' pull down list."              | "The height of the pull down list is 7 row；"      |
      | "Switch to 'Alignment' tab page, check 'Vertical' pull down list."                    | "The height of the pull down list is 4 row；"      |
      | "Repeat step4-8 with the 'Text properties' sidebar."                                  | "All pull down lists' height and scroll bar are right." |
      | "Notes: under linux platform the 'Font' and 'Size' are not pull down list, so pls skip them." | ""                                                  |
