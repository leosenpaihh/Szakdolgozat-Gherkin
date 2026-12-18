# Cluster: 172
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 172
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-247_Graphic_bullet-Export_Import.html
Feature: Export and Import of Symphony documents with graphic bullets

  Background:
    Given a Symphony document containing graphic bullets

  Scenario: Export and Import graphic bullets across MS Word 2003 and Symphony
    Given I open the sample in MS Word 2003
    Then the sample file should open and all bullets should display well
    When I perform operations including delete, modify, insert, increase indent, and decrease indent
    Then the operations should execute correctly
    When I close and reopen the file with Symphony
    Then the sample file should open and all bullets should display well
    When I perform operations including delete, modify, insert, increase indent, and decrease indent
    Then the operations should execute correctly
    When I save it in .odt format and reopen it with Symphony
    Then the sample file should open and all bullets should display well
    When I perform operations including delete, modify, insert, increase indent, and decrease indent
    Then the operations should execute correctly
    When I save it in .doc format and reopen it with Symphony
    Then the sample file should open and all bullets should display well
    When I perform operations including delete, modify, insert, increase indent, and decrease indent
    Then the operations should execute correctly
    When I save it in .doc format and reopen it with MS Word 2003
    Then the sample file should open and all bullets should display well
    When I close and reopen with Symphony
    Then the sample file should open and all bullets should display well

