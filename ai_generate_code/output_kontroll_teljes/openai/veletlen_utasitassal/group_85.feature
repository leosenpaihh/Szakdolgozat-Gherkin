# Csoport: 85
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Accessibility and Functionality Testing in AOO

  Background:
    Given I have AOO installed

  Scenario Outline: Support Object information and display Accessibility for AOO Calc
    When I <action>
    Then <expected_result>

    Examples:
      | action                                                                                                      | expected_result                                          |
      | Launch AOO and Click "Database".                                                                           | "Database Wizard" window pops up.                       |
      | In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish" | Existing database file "Test.odb" window opens up.    |
      | Click "Tables" then in the Tasks panel click on "Create Table in Design View".                             | Table Design window opens up with Field Name, Field Type, Description and in bottom pane is Field Properties. |
      | Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank. | Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank (which are default) or set as desired. |
      | Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]" and type in a description for field in the description area or leave description blank. | Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1 or set as desired. |
      | Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank. | Under Field Properties it shows: Entry Required----No, Length----50, Default value----Blank or set as required. |
      | Click the Close button.                                                                                     | A dialogue box opens up asking Do you want to save the changes? |
      | Click the "Yes" button to save table design.                                                                | "Save As" dialogue box opens up.                        |
      | Type Table Name as "Bird" (Do not use spaces in the name), then click "OK".                               | "No primary key" dialogue box opens up.                 |
      | Click "Yes" on "No primary key" dialogue box to create primary key.                                        | It will return to Database window and table appears in it with the name "Bird". |

  Scenario Outline: Check OOXML(MS PowerPoint) support with feature Curve Up Effect Entrance Animation
    When I <action>
    Then <expected_result>

    Examples:
      | action                                                                                             | expected_result                                          |
      | Open the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx from svn in MS PowerPoint 2007, Play it by main menu (or press F5) | See animation effect (see attached: FFCMS2007FFCSD_Animation_CurveUp0010.avi) |
      | Open it in AOO                                                                                   | It can be opened successfully                          |
      | Play it by main menu (or press F5)                                                               | It displays the same between MS PowerPoint and AOO Impress |

  Scenario: Field Names are no longer shown for Input Fields
    When I Start AOO Writer
    Then Start Successfully.

    When I Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button.
    Then The reference was inserted in Frame successfully

    When I Check Field name in text area
    Then Field Names are no longer shown for Input Field
