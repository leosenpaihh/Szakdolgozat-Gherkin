# Csoport: 171
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table Formatting in AOO

  Background:
    Given Open AOO

  Scenario: Test Table Background Color Setting
    When I create a new writer document
    Then the document is new successfully
    When I insert a table and set the table background color
    Then the table background color is setting successfully
    When I save to odt, close and reopen, and check the table background
    Then the table backcolor is same with the previous step
    When I close AOO
    Then AOO closes successfully

  Scenario: Test Set Table Row Height
    When I create a new writer document
    Then a text document is newed successfully
    When I insert a table
    Then the table is inserted successfully
    When I set the table first row height and check off autoheight
    Then the height is set successfully
    When I save to odt, close and reopen the odt document
    Then I can save, close and reopen
    When I check the table first row height setting
    Then the table row height is same with the previous step setting, and autoheight is not checked
    When I close AOO
    Then AOO closes successfully

  Scenario: Test Setting Table Border
    When I create a new writer document
    Then the document is new successfully
    When I insert a table and set the table border with topline, bottomline, leftline, rightline, horizontalline, verticalline, including line color and line style
    Then the border is set successfully
    When I save to odt, close, and reopen to check the table border setting
    Then the table border setting is same with the previous step setting
    When I close AOO
    Then AOO closes successfully
