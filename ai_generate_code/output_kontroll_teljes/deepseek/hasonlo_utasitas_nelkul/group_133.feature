# Csoport: 133
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Character formatting in Writer documents

  Scenario: AOOTest-107 Pure text character color
    Given Open AOO
    When new a writer document
    Then new successfuly
    When insert some text and set character color
    Then setting successfully
    When save to odt,close and reopen to check the character color
    Then same with step2
    When save to doc,close and reopen to check the character color
    Then same with step 2
    When close AOO
    Then close successfully

  Scenario: AOOTest-105 Pure text background color
    Given Open AOO
    When new a writer document
    Then new successfully
    When insert some text and set background color
    Then setting successfully
    When save to odt,close and reopen to check the text background color
    Then same with step 2
    When save to doc,close and reopen to check the text background color
    Then same with step 2
    When close AOO
    Then close successfully
