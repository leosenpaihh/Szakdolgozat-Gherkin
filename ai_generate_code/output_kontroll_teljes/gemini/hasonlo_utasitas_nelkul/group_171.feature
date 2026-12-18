# Csoport: 171
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table background color setting
  Background:
    Given Open AOO

  Scenario: Test Table background color setting
    Given New a writer document
    When Insert a table,and set table background color
    And save to odt,close and reopen,check the table background
    Then the table backcolor is same with step2
    And Close AOO

Feature: Table Row Height
  Background:
    Given Open AOO

  Scenario: Test set table row height
    Given New a writer document
    When Insert a table
    And set table first row height,and check off autoheight
    And save to odt,close and reopen the odt document
    Then check the table first row height setting
    And close AOO

Feature: Table Border
  Background:
    Given Open AOO

  Scenario: Test setting table border
    Given New a writer document
    When insert table,and set table border topline,bottomlin,leftline,rightline,horizontalline,verticalline,include line color,line style
    And sava to odt,close and reopen to check the table border setting
    Then the table border setting is same with step2 setting
    And close AOO
