# Csoport: 75
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Fill direction functionality

  Scenario Outline: Fill selected cells in a given direction
    Given a new spreadsheet is created
    When I select cells in <selectionType> and choose 'Edit - Fill'
    Then the <menuItem> menu item should be disabled
    When I input <contentType> into cells and select a range covering these cells
    Then the contents are input properly
    When I choose 'Edit - Fill - <direction>'
    Then the selected range is properly filled with contents from the <sourceCells> copied into the <targetCells>, overwriting original contents
    When I repeat the fill operation several times with different contents and cell ranges
    Then the fill behavior remains consistent
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

    Examples:
      | selectionType | menuItem | contentType        | direction | sourceCells      | targetCells   |
      | one column    | Left     | data and texts     | Left      | far right cells  | cells to left |
      | one row       | Up       | data and texts     | Up        | bottom most cells| cells above   |
