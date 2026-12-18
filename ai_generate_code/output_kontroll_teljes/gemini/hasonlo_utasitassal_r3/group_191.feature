# Csoport: 191
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation in Apache OpenOffice

Scenario: Create charts with stack series and smooth lines in Impress
  Given the user is in Impress
  When the user creates all chart types
  And the user enables stack series and smooth lines
  Then the chart should be created with the specified variables

Scenario Outline: Create 3D charts in Writer
  Given the user starts a Writer document
  When the user creates all 3D type charts using default variables
  And the user saves the document
  And the user reopens the document
  Then the charts should show up with no change

Scenario: Create all chart types in Writer with default settings
  Given the user is in Writer
  When the user creates all chart types using default variables
  Then the charts should be created successfully
