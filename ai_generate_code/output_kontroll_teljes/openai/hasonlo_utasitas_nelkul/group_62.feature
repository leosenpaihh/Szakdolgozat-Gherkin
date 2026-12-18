# Csoport: 62
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html

Feature: Test Height of Pull Down Lists in Various Dialogs

  Background:
    Given I have enabled 'Asian languages support'

  Scenario: Check height of pull down lists in Format Cells dialog - Test Case 1
    When I create a new spreadsheet
    And I open the 'Format Cells' dialog
    And I switch to 'Font' tab page
    Then the height of the 2 'Font' pull down lists is 7 rows
    And the height of the 2 'Size' pull down lists is 7 rows
    And the height of the 2 'Language' pull down lists is 7 rows
    And I switch to 'Font Effects' tab page
    Then the height of the 'Underlining' pull down list is 7 rows
    And I repeat the checks with the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar are right

  Scenario: Check height of pull down lists in Format Cells dialog - Test Case 2
    When I create a new spreadsheet
    And I open the 'Format Cells' dialog
    And I switch to 'Font' tab page
    Then the height of the 2 'Font' pull down lists is 7 rows
    And the height of the 2 'Size' pull down lists is 7 rows
    And the height of the first 'Language' pull down list is 7 rows
    And I switch to 'Font Effects' tab page
    Then the height of the 'Underlining' pull down list is 7 rows
    And I switch to 'Alignment' tab page
    Then the height of the 'Vertical' pull down list is 4 rows
    And I repeat the checks with the 'Text properties' sidebar
    Then all pull down lists' height and scroll bar are right
    And I note that under Linux platform the 'Font' and 'Size' are not pull down lists, so I skip them
