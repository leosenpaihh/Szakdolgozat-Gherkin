# Cluster: 163
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 163
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-173_PureText-Rotation_and_Scale_Width.html
Feature: Pure Text Rotation and Scale Width

  Background:
    Given open AOO

  Scenario Outline: Test set pure text rotation and scale width
    Given new a writer document
    When input some text, and set rotation 0 degree, scale width is 150%
    And repeat step 2 for 2 times, and set rotation <rotation_degrees>
    And save to <format>, close and reopen to check the rotation degree and scale width
    Then the settings should be the same as in the original steps
    And close AOO

    Examples:
      | format | rotation_degrees |
      | odt    | 90 degree, 270 degree |
      | doc    | 90 degree, 270 degree |

