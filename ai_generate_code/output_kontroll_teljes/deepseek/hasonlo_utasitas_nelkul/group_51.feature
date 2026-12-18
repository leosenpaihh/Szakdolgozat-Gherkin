# Csoport: 51
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Writer Chart Position and Size Dialog Undo Redo

  Scenario: AOOTest-644 Writer Chart Legend Position and Size Dialog Undo Redo
    Given New a Text Document
    And Create a chart with any type in the new created document
    When Select the legend inside the new created chart
    Then The Legend could be selected
    When Right click on the legend
    Then The item 'Position and Size...' inside the pop up context menu
    When Choose the item 'Position and Size...' item
    Then The 'Position and Size' dialog created correctly
    When Change value inside spin box 'Position X' to '4'
    And Change value inside spin box 'Position Y' to '2'
    And Press the 'Reset' push button
    Then All changes in step 6-7 return to initial values
    When Change the selected point in 'Base Point' to the middle-center one
    And Repeat step 6-7
    And Press the 'OK' push button
    Then The dialog closed correctly
    When Choose item by Main Menu Format-Position and Size...
    Then The 'Position and Size' dialog created correctly
    When Press the 'Cancel' push button
    Then The dialog closed correctly
    When Press short cut key 'CTRL'+Z
    Then The modifications in step 11 should be undone
    When Choose item by Main Menu Edit-Redo
    Then The modifications undone in 14 should be redone
    And Manual
    And Importance:

  Scenario: AOOTest-653 Writer Chart Wall Position and Size Dialog Undo Redo
    Given New a Text Document
    And Create a chart with any type in the new created document
    When Select the Wall inside the new created chart
    Then The Wall could be selected
    When Right click on the Wall
    Then The item 'Position and Size...' inside the pop up context menu
    When Choose the item 'Position and Size...' item
    Then The 'Position and Size' dialog created correctly
    When Change value inside spin box 'Position X' to '4'
    And Change value inside spin box 'Position Y' to '2'
    And Change value inside spin box 'Width' to '4'
    Then The value inside spin box 'Height' should be changed to 2.28
    When Press the 'Reset' push button
    Then All changes in step 6-8 return to initial values
    When Change the selected point in 'Base Point' to the middle-center one
    And Repeat step 6-8
    And Press the 'OK' push button
    Then The dialog closed correctly
    When Choose item by Main Menu-Format-Position and Size...
    Then The 'Position and Size' dialog created correctly
    When Press the 'Cancel' push button
    Then The dialog closed correctly
    When Press short cut key 'CTRL'+Z
    Then The modifications in step 10-11 should be undone
    When Choose item by Main Menu-Edit-Redo
    Then The modifications undone in 15 should be redone
    And Manual
    And Importance:
