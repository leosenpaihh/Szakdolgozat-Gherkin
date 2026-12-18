# Cluster: 62
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
Feature: AOOTest-272 Misc Usability Enhancements - Height of Pull down Lists Text Properties SC

  Scenario: Verify the height of pull down lists in Format Cells dialog and Text properties sidebar
    Given New a SC.
    And Enabled 'Aisan languages support'.
    And Input some texts and open the 'Format Cells' dialog.
    When Switch to 'Font' tab page
    Then The height of the 2 'Font' pull down lists is 7 row
    And The height of the 2 'Size' pull down lists is 7 row
    And The height of the 2 'Language' pull down lists is 7 row
    When Switch to 'Font Effects' tab page
    Then The height of the 'Underlining' pull down list is 7 row
    When Repeat step 4-7 with the 'Text properties' sidebar
    Then All pull down lists' height and scroll bar are right

# Source: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html
Feature: AOOTest-271 Misc Usability Enhancements Height of Pull Down Lists Text and Cell Properties SC

  Scenario: Verify height of pull down lists in Format Cells dialog and Text properties sidebar
    Given New a SC.
    And Enabled 'Aisan languages support' from 'Tools-)Option-)Show UI elements for East Asian writings'
    When Open the 'Format Cells' dialog.
    And Switch to 'Font' tab page, check the 2 'Font' pull down lists.
    Then The height of the 2 pull down lists is 7 row
    When Check the 2 'Size' pull down lists.
    Then The height of the 2 pull down lists is 7 row
    When Check the 2 'Language' pull down lists.
    Then The first language height of the pull down lists is 7 row
    When Switch to 'Font Effects' tab page, check 'Underlining' pull down list.
    Then The height of the pull down list is 7 row
    When Switch to 'Alignment' tab page, check 'Vertical' pull down list.
    Then The height of the pull down list is 4 row
    When Repeat step4-8 with the 'Text properties' sidebar.
    Then All pull down lists' height and scroll bar are right.
    And Notes: under linux platform the 'Font' and 'Size' are not pull down list, so pls skip them.

