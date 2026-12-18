# Csoport: 85
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Object Information and Display Accessibility in AOO Calc

  Scenario: Support Object information and display accessibility
    Given AOO is launched and "Database" is clicked
    Then "Database Wizard" window pops up
    When option "open an existing database file" is checked and "Test" is selected from the list box and "Finish" is clicked
    Then existing database file "Test.odb" window opens up
    When "Tables" is clicked and "Create Table in Design View" is clicked in the Tasks panel
    Then Table Design window opens up with Field Name, Field Type, Description and Field Properties
    When "BirdName" is entered as first Field Name with default Field Type "Text [VARCHAR]" and a description
    Then Field Properties shows Entry Required as no, Length as 50, Default Value as Blank
    When "BirdLength" is entered as next Field Name with Field Type "Number [Numeric]" and a description
    Then Field Properties shows Entry Required as No, Length as 50, Decimal Places as 1
    When "Dominant Color" is entered as next Field Name with Field Type "Text [Varchar]" and a description
    Then Field Properties shows Entry Required as No, Length as 50, Default value as Blank
    When the Close button is clicked
    Then a dialogue box opens asking whether to save the changes
    When the "Yes" button is clicked to save table design
    Then "Save As" dialogue box opens up
    When Table Name "Bird" is typed and "OK" is clicked
    Then "No primary key" dialogue box opens up
    When "Yes" is clicked on "No primary key" dialogue box
    Then it returns to Database window and table "Bird" appears

  Scenario: Check OOXML support for Curve Up Effect Entrance Animation in AOO
    Given the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx is opened in MS PowerPoint 2007 and animation effect is verified
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played in AOO Impress by main menu or pressing F5
    Then it displays the same animation effect as in MS PowerPoint

  Scenario: Field Names are no longer shown for Input Fields
    Given AOO Writer is started successfully
    When a new field is created via "Create->Field->Others...", "Input field" is selected in the Type list, help tip text is entered, Insert is clicked, and OK is clicked
    Then the reference is inserted in Frame successfully
    When the field name is checked in the text area
    Then Field Names are no longer shown for Input Field
