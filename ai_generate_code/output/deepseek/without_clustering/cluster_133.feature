# Cluster: 133
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-107_PureText-Character_Color.html
Feature: Text Character Color

  Scenario: Test text character color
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

# Source: AOOTest-105_PureText-Bakground_color.html
Feature: Pure Text Background Color

  Scenario: Set character background color and verify persistence in ODT and DOC formats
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

