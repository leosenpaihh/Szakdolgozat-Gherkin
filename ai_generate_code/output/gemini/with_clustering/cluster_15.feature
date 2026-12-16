# Cluster: 15
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Export symphony documents with graphic bullets to MS Word 2003

  Scenario Outline: Validate graphic bullet document operations and export
    Given a user opens the sample file "<file>"
    When the user performs specific document editing actions including "<insertion_point>"
    And the user modifies a graphic bullet
    And the user deletes a graphic bullet
    And the user performs undo and redo operations
    And the user saves the document as a .doc file
    Then the document can be reopened in both Symphony and MS Word 2003 with bullets displayed correctly

    Examples:
      | file                                        | insertion_point                                              |
      | AOOTest-248_Graphic_Bullet-Export-customized | page 4, inserting text between lines with customized bullets |
      | AOOTest-250_Graphic_Bullet-Export-Indent     | page 6, inserting text with 22 indentations                  |
      | AOOTest-251_Graphic_Bullet-Export-Multilevel | page 6, inserting text between different level bullets       |