# Csoport: 24
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Document Formatting and Functionality Tests

  Background:
    Given a user has access to the application

  Scenario Outline: Chart Title Format Dialog Borders
    When the user creates a new text document
    And the user creates a chart with any type in the new created document
    And the user chooses item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When the user inputs '<title>' in the input field 'Title'
    And the user presses push button 'OK'
    Then the dialog closes correctly
    When the user picks up the newly created title and right clicks on it
    Then the context menu shows up correctly
    When the user chooses item 'Format Title...'
    Then the dialog 'Main Title' shows up correctly
    When the user switches to tab page 'Borders'
    And the user chooses '<style>' in list box 'Style'
    And the user chooses '<color>' in color picker
    And the user inputs '<width>' in Spin box 'Width'
    And the user inputs '<transparency>' in Spin box 'Transparency'
    When the user presses push button 'Reset'
    Then all the changes should be discarded
    When the user repeats the steps from above
    And the user presses push button 'OK'
    Then the dialog 'Main Title' closes correctly
    When the user chooses item via Main Menu-)Layout-)Format Selection...
    Then the dialog 'Main Title' should show up correctly
    When the user presses push button 'Cancel'
    Then the dialog 'Main Title' closes correctly

    Examples:
      | title      | style         | color            | width | transparency |
      | This case  | 2 dots 1 dash | Yellow Green 3  | 0.3   | 50%          |

  Scenario Outline: Cross Reference Equation
    When the user opens the sample document 'MS2007FFCSW_CrossReference_Bookmark0000.docx' in MS Word 2007
    And the user opens it in AOO
    Then it can be opened successfully
    When the user checks the bookmark as cross reference in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

    Examples:
      | sample document |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx |

  Scenario Outline: Table of Objects
    When the user creates a new SW
    And the user inserts an object, changes its name to 'ob1', and adds caption 'c_ob1'
    And the user inserts other objects with different names and captions
    Then several objects are inserted
    When the user selects menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When the user inputs a title and selects 'Table of Objects' from Type combo box
    Then the Create from section is changed
    When the user checks on some object types and confirms
    Then the Table of Objects is inserted

  Scenario Outline: Auto Text Functionality
    When the user creates a new SW
    And the user selects menu Edit-)Auto Text
    Then the Auto Text dialog pops up
    When the user selects a category in the list and clicks Auto Text button
    Then the context menu is displayed
    When the user selects an Auto Text entry in the list and clicks Auto Text button
    Then the context menu is displayed
    When the user switches between category and Auto Text entry
    Then the context menu of Auto Text button is correct

  Scenario Outline: Column Width and Space
    When the user opens the sample document 'FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx' in MS Word 2007
    And the user opens it in AOO
    Then it can be opened successfully
    When the user checks the following character styles in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

    Examples:
      | sample document |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |

  Scenario Outline: Function Combine with Manual Input
    When the user launches the application
    Then the application is launched successfully
    When the user creates a new SC document
    Then the document is created successfully
    When the user clicks 'Data-)Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to 'Criteria' tab, selects 'Cell range' from 'Allow' and clicks 'Shrink' button
    Then the shrink window pops up
    When the user inputs '<legal value>' directly into shrink window and clicks 'Shrink' button
    Then the shrink window closes and switches back to 'Validity' dialog
    When the user clicks 'OK' button in 'Validity' dialog
    Then the user completes the process

    Examples:
      | legal value         |
      | $A.$C$12:$E$15      |
