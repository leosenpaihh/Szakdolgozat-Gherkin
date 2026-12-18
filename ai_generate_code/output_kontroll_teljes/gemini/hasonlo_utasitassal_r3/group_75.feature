# Csoport: 75
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Automatically fill cells in a spreadsheet

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify fill direction functionality
    Given I input data into a range of cells
    When I select the range and choose "Edit -> Fill -> <direction>"
    Then the selected range is filled by copying contents from the <source_reference> cells to the <target_direction> cells
    And the original contents in the target cells are overwritten
    And undo and redo operations perform properly
    And the filled contents are saved after closing and re-opening the file

    Examples:
      | direction | source_reference | target_direction |
      | Left      | far right        | left             |
      | Up        | bottom most      | above            |

  Scenario Outline: Verify fill menu item is disabled for insufficient selection
    When I select cells in one <dimension>
    And I choose "Edit -> Fill"
    Then the "<direction>" menu item should be disabled

    Examples:
      | dimension | direction |
      | column    | Left      |
      | row       | Up        |
