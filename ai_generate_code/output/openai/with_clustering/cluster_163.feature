# Cluster: 163
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 163
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-173_PureText-Rotation_and_Scale_Width.html
Feature: Test Pure Text Rotation and Scale Width

  Background:
    Given I open AOO

  Scenario: Test setting rotation and scale width in a writer document
    When I create a new writer document
    Then the new document is created successfully

    When I input some text and set rotation to 0 degrees and scale width to 150%
    Then the settings are applied successfully

    And I repeat the previous step for 2 times, setting rotation to 90 degrees and 270 degrees
    Then the settings are applied successfully

    When I save the document as ODT, close it, and reopen to check rotation degree and scale width
    Then it should be the same as settings in the previous steps

    When I save the document as DOC, close it, and reopen to check rotation degree and scale width
    Then it should be the same as settings in the previous steps

    When I close AOO
    Then AOO is closed successfully

