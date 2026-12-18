# Csoport: 20
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1815_Underline_color.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: Verify OOXML and Graphics bullet support

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with various features 
    When the user opens the sample document "<sample_document>" in "<application>"
    Then it can be opened successfully
    And the user plays it to see the animation effect
    Then it displays the same between "<application>" and "<target_application>"

    Examples:
      | sample_document                                             | application         | target_application     |
      | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx    | MS Word 2007       | AOO Writer            |
      | FFCMS2007FFCSD_Animation_Descend0010.pptx                 | MS PowerPoint 2007 | AOO Impress           |

  Scenario: Adjust chart type in a spreadsheet
    Given the user launches the application and creates a spreadsheet document
    When the user inputs data into the document
    And selects a range of data and clicks Insert -> Chart
    And clicks the Finish button
    Then a chart is created on the selected range
    When the user double-clicks the chart to enter chart edit mode
    And clicks Layout -> Chart Type
    Then the Chart Type dialog pops up
    And the user checks 'Bar' in the left panel
    Then Bar type is displayed in the right panel
    When the user selects one type in the type list
    Then the chart changes to the selected 3D type
    When the user changes the 3D Look to Simple or Realistic
    Then the chart changes to the setting
    When the user changes the 3D Look Shape
    Then the chart changes to the setting
    When the user clicks OK
    And saves and closes the document
    And reopens the document
    Then the chart setting is not lost

  Scenario: Verify graphic bullet export to MS Word 2003
    Given the user opens the sample file with Symphony
    Then it can open successfully and all bullets display well
    When the user goes to page 6 and inserts some text between two lines with an increase indent of 22 times
    Then a bullet will be added automatically beyond this text
    When the user selects some graphic bullet with an increase indent of 2 times and modifies it to another format graphic bullet
    Then it can be modified successfully
    When the user selects some graphic bullet with an increase indent of 1 time and deletes it
    Then it can be deleted successfully
    When the user undoes all previous steps and then redoes all previous steps
    Then undo/redo is successful
    When the user saves the sample file in *.doc type and reopens it with Symphony
    Then it can reopen and all graphic bullets display well
    When the user closes the sample file and reopens it with MS Word 2003
    Then it can reopen and all graphic bullets display well
