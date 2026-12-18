# Csoport: 191
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation

  Scenario: Create stack chart with smooth lines in Impress
    Given an Impress document is open
    When I create all type charts in Impress with stack series and smooth lines variables covered
    Then the charts are created successfully

  Scenario: Create all 3D type charts in Writer
    Given a Writer document is open
    When I create all 3D type charts in Writer using default variables
    And I save the document and open it again
    Then charts should show up with no change

  Scenario: Create all type charts in Writer using default variables
    Given a Writer document is open
    When I create all type charts in Writer using default variables
    Then the charts are created successfully
