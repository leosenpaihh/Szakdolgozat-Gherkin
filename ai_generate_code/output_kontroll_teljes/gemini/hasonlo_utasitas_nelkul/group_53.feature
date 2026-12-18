# Csoport: 53
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: AOO Calc Accessibility and Database Table Creation

  Background:
    Given I have launched AOO
    And I click "Database"
    And the "Database Wizard" window pops up
    And I check "open an existing database file"
    And I select "Test" from the list box
    And I click "Finish"
    And the existing database file "Test.odb" window opens

  Scenario: Verify Object information and display Accessibility for AOO Calc
    When I click "Tables"
    And I click on "Create Table in Design View"
    Then the "Table Design" window opens
    And I enter "BirdName" in the first Field Name with Field Type "Text [VARCHAR]"
    And "Field Properties" shows "Entry Required---no, Length---50, Default Value---Blank"
    And I enter "BirdLength" in the next row with Field Type "Number [Numeric]"
    And "Field Properties" shows "Entry Required---No, Length---50, Decimal Places---1"
    And I enter "Dominant Color" in the next row with Field Type "Text[Varchar]"
    And "Field Properties" shows "Entry Required----No, Lenght----50, Default value----Blank"
    And I click the Close button
    And a dialogue box asks if I want to save changes
    And I click "Yes"
    And the "Save As" dialogue box opens
    And I type "Bird" as the Table Name and click "OK"
    And the "No primary key" dialogue box opens
    And I click "Yes" to create a primary key
    Then the system returns to the Database window and the table "Bird" appears

  Scenario: Create Table in Design View
    When I click "Tables"
    And I click on "Create Table in Design View"
    Then the "Table Design" window opens
    And I enter "BirdName" in the first Field Name with Field Type "Text [VARCHAR]"
    And "Field Properties" shows "Entry Required---no, Length---50, Default Value---Blank"
    And I enter "BirdLength" in the next row with Field Type "Number [Numeric]"
    And "Field Properties" shows "Entry Required---No, Length---50, Decimal Places---1"
    And I enter "Dominant Color" in the next row with Field Type "Text[Varchar]"
    And "Field Properties" shows "Entry Required----No, Lenght----50, Default value----Blank"
    And I click the Close button
    And a dialogue box asks if I want to save changes
    And I click "Yes"
    And the "Save As" dialogue box opens
    And I type "Bird" as the Table Name and click "OK"
    And the "No primary key" dialogue box opens
    And I click "Yes" to create a primary key
    Then the system returns to the Database window and the table "Bird" appears
