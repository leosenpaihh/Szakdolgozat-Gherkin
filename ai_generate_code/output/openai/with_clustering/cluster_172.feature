# Cluster: 172
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 172
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-247_Graphic_bullet-Export_Import.html
Feature: Export and Import Symphony Document with Graphic Bullets

  Background:
    Given a Symphony document containing graphic bullets

  Scenario: Export and import graphic bullets correctly
    When I open the sample in MS Word 2003
    Then I can open the sample file, and all bullets display well

    When I do some operation, as delete, modify, insert, increase indent, decrease indent
    Then I can execute correctly

    When I close it and reopen it with Symphony
    Then I can open the sample file, and all bullets display well

    When I repeat the previous operation
    Then I can open the sample file, and all bullets display well

    When I save it in *.odt type and reopen it with Symphony
    Then I can open the sample file, and all bullets display well

    When I repeat the previous operation
    Then I can open the sample file, and all bullets display well

    When I save it in *.doc type and reopen it with Symphony
    Then I can open the sample file, and all bullets display well

    When I repeat the previous operation
    Then I can open the sample file, and all bullets display well

    When I save it in *.doc type, and reopen it with MS Word 2003
    Then I can open the sample file, and all bullets display well

    When I close it and reopen with Symphony
    Then I can open the sample file, and all bullets display well

