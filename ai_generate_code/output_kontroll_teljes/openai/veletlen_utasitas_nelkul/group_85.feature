# Csoport: 85
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Accessibility testing for AOO Calc and AOO Impress

  Background:
    Given I have launched AOO

  Scenario: Support Object information and display Accessibility for AOO Calc
    When I open AOO and click "Database"
    Then "Database Wizard" window pops up
    When I check option "open an existing database file" and select recently used db file "Test" from the list box then click "Finish"
    Then Existing database file "Test.odb" window opens up
    When I click "Tables" then in the Tasks panel click on "Create Table in Design View"
    Then Table Design window opens up with Field Name, Field Type, Description and in bottom pane is Field Properties
    When I type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area 
    Then Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank
    When I click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]" and type in a description for field in the description area 
    Then Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1
    When I click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area 
    Then Under Field Properties it shows: Entry Required----No, Length----50, Default value----Blank
    When I click the Close button
    Then A dialogue box opens up asking Do you want to save the changes?
    When I click the "Yes" button to save table design
    Then "Save As" dialogue box opens up
    When I type Table Name as "Bird" then click "OK"
    Then "No primary key" dialogue box opens up
    When I click "Yes" on "No primary key" dialogue box to create primary key
    Then It will return to the Database window and table appears in it with the name "Bird"

  Scenario: Check OOXML support with Curve Up Effect Entrance Animation in AOO
    When I open the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then It can be opened successfully
    When I play it by main menu or press F5
    Then It displays the same between MS PowerPoint and AOO Impress

  Scenario: Field Names are no longer shown for Input Fields
    When I start AOO Writer
    Then Start Successfully
    When I create a new field by "Create->Field->Others..." 
    And I switch to Functions Tab 
    And I select "Input field" in the Type list area 
    And I type the text that I want to display as a help tip when I rest the mouse pointer over the field 
    And I click Insert button 
    And I click OK button
    Then The reference was inserted in Frame successfully
    When I check Field name in text area
    Then Field Names are no longer shown for Input Field
