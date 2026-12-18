# Csoport: 85
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Accessibility and OOXML support in AOO

Background:
  Given AOO is launched

Scenario: AOOTest-1768 Object information and display Accessibility for AOO Calc
  When the user clicks "Database"
  Then the "Database Wizard" window pops up
  When the user checks the option "open an existing database file" and selects the recently used database file "Test" from the list box and clicks "Finish"
  Then the existing database file "Test.odb" window opens up
  When the user clicks "Tables" and in the Tasks panel clicks on "Create Table in Design View"
  Then the Table Design window opens up with Field Name, Field Type, Description and in the bottom pane Field Properties
  When the user types "BirdName" as the first Field Name and selects the default Field Type as "Text [VARCHAR]" and enters a description or leaves it blank
  Then under Field Properties it shows Entry Required---no, Length---50, Default Value---Blank or as desired
  When the user clicks in the next row and enters "BirdLength" as the next Field Name and changes the Field Type to "Number [Numeric]" and enters a description or leaves it blank
  Then under Field Properties it shows Entry Required---No, Length---50, Decimal Places---1 or as desired
  When the user clicks in the next row and enters "Dominant Color" as the next Field Name and changes the Field Type to "Text[Varchar]" and enters a description or leaves it blank
  Then under Field Properties it shows Entry Required----No, Length----50, Default value----Blank or as required
  When the user clicks the Close button
  Then a dialogue box opens up asking whether to save the changes
  When the user clicks the "Yes" button to save the table design
  Then the "Save As" dialogue box opens up
  When the user types the Table Name as "Bird" and clicks "OK"
  Then the "No primary key" dialogue box opens up
  When the user clicks "Yes" on the "No primary key" dialogue box to create a primary key
  Then the user is returned to the Database window and the table appears in it with the name "Bird"

Scenario: AOOTest-1979 Animation Entrance Curve Up Effect
  Given the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx is obtained
  When the user opens the sample document in AOO
  Then it can be opened successfully
  When the user plays it by the main menu or presses F5
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-2026 Text Input Field No Field Names for Input Fields
  Given the user starts AOO Writer
  Then it starts successfully
  When the user creates a new field by "Create->Field->Others...", switches to the Functions Tab, selects "Input field" in the Type list area, types the text to display as a help tip, clicks the Insert button, and clicks OK
  Then the reference is inserted in the Frame successfully
  When the user checks the Field name in the text area
  Then the Field Names are no longer shown for Input Field
