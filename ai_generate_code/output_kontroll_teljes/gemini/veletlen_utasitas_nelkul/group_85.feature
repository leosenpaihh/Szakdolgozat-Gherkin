# Csoport: 85
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Object information, display, and accessibility for AOO Calc

Scenario: Verify AOO Calc accessibility for object information
Given I launch AOO and click Database
When I select open an existing database file "Test" in the Database Wizard and click Finish
Then the existing database file "Test.odb" window should open
When I click Tables then click Create Table in Design View
Then the Table Design window should open
When I enter field "BirdName" as Text
And I enter field "BirdLength" as Number
And I enter field "Dominant Color" as Text
And I click the Close button
Then a dialogue box should ask to save changes
When I click Yes
Then the Save As dialogue box should open
When I type Table Name as "Bird" and click OK
Then a No primary key dialogue box should open
When I click Yes to create primary key
Then I return to the Database window and the table "Bird" should appear

Feature: OOXML PowerPoint animation support

Scenario: Verify Curve Up Entrance animation effect
Given I have access to the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx
When I open the document in AOO Impress
Then the document should open successfully
When I play the presentation
Then it should display the same animation effect as MS PowerPoint

Feature: Input field display in AOO Writer

Scenario: Verify input field names are hidden
Given I start AOO Writer
When I create a new input field via Insert Field Others and Functions tab
And I type text for the help tip and click Insert
Then the field should be inserted in the document
And the Field Name should not be visible in the text area
