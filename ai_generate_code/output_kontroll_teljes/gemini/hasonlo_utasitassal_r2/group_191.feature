# Csoport: 191
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart Creation in OpenOffice

Scenario Outline: Create charts with various configurations in Impress and Writer
  Given I am using the application "AOOTest-<TestID>"
  When I create charts of type "<ChartType>"
  And I apply settings "<Settings>"
  And I save the document and open it again
  Then the charts should display correctly with no changes

  Examples:
    | TestID | ChartType | Settings |
    | 633 | All | Stack series and smooth lines |
    | 631 | 3D | Default |
    | 632 | All | Default |
