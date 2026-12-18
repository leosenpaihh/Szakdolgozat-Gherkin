# Cluster: 177
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 177
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-108_PureText-Change_Case.html
Feature: Change text case in AOO Writer

  Background:
    Given Open AOO

  Scenario Outline: Test text change case and file persistence
    Given new a writer document
    And insert some text and set changecase as "capital every word"
    And repeat step 2 for 4 times,and set change case as <case_types>
    When save to <file_format>,close and reopen to check the text change case
    Then the text case should be same with step 2 & 3
    And close AOO

    Examples:
      | file_format | case_types |
      | odt         | lower case,upper case,smallcaps case,no case |
      | doc         | lower case,upper case,smallcaps case,no case |

