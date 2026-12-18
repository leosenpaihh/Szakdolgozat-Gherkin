# Cluster: 163
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 163
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-173_PureText-Rotation_and_Scale_Width.html
Feature: Pure text rotation and scale width

  Scenario: Test set pure text rotation and scale width

    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set rotation 0 degree, scale width is 150%
    Then setting successfully
    When repeat step 2 for 2 times, and set rotation 90 degree, 270 degree
    Then setting successfully
    When save to odt, close and reopen to check the rotation degree and scale width
    Then same with setting in step 2&3
    When save to doc, close and reopen to check the rotation degree and scale width
    Then same with setting in step 2&3
    When close AOO
    Then close successfully

