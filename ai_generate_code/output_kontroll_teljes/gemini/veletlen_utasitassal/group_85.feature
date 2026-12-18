# Csoport: 85
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Apache OpenOffice Functionality and Accessibility

Background:
  Given Apache OpenOffice is launched

Scenario: Accessibility validation for AOO Calc Table Design
  When the user clicks "Database"
  And the user selects "open an existing database file" and chooses "Test.odb"
  And the user clicks "Finish"
  And the user clicks "Tables" and selects "Create Table in Design View"
  And the user enters fields with names "BirdName", "BirdLength", and "Dominant Color" with corresponding types
  And the user closes the design window
  And the user saves the table as "Bird"
  Then the visual focus indicators and object information for the table design must be accessible per IA2 standards

Scenario Outline: Validate OOXML Curve Up Entrance Animation Effect
  Given a sample document "<document>" exists
  When the document is opened in Apache OpenOffice
  And the presentation is played
  Then the animation effect should match the behavior in MS PowerPoint 2007

  Examples:
    | document                                    |
    | FFCMS2007FFCSD_Animation_CurveUp0010.pptx |

Scenario: Verify Input Field display in Writer
  Given a new document is open
  When the user inserts an "Input field" via the Functions Tab
  And the user provides help tip text
  Then the field name should not be visible within the text area
