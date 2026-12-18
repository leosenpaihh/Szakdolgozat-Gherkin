# Csoport: 24
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Writer Chart Title Format Dialog Borders

Background: 
  Given a new text document is created

Scenario: Verify the title format settings
  When a chart with any type is created in the new document
  And the item is chosen via Main Menu-)Insert-)Titles
  Then the dialog 'Titles' shows up correctly
  When 'This case' is input in the input field 'Title'
  And the push button 'OK' is pressed
  Then the dialog closes correctly
  When the new created title is picked up and right clicked
  Then the context menu shows up correctly
  When 'Format Title...' is chosen
  Then the dialog 'Main Title' shows up correctly
  When switching to tab page 'Borders'
  And '2 dots 1 dash' is chosen in list box 'Style'
  And 'Yellow Green 3' is chosen in color picker
  And '0.3' is input in Spin box 'Width'
  And '50%' is input in Spin box 'Transparency'
  And the push button 'Reset' is pressed
  Then all the changes given should be discarded
  When steps 8 to 12 are repeated
  And the push button 'OK' is pressed
  Then the dialog 'Main Title' closes correctly
  When the item is chosen via Main Menu-)Layout-)Format Selection
  Then the Dialog 'Main Title' shows up correctly
  When the push button 'Cancel' is pressed
  Then the dialog 'Main Title' closes correctly

Feature: Cross Reference Equation

Background: 
  Given an Apache.org account is needed to get the sample document

Scenario: Check OOXML(MS Word) support with the feature Cross reference(equation)
  When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
  And it is opened in AOO
  Then it can be opened successfully
  When the bookmark as cross reference in both documents is checked
  Then it displays the same between MS Word and AOO Writer

Feature: Table of Objects

Background: 
  Given a new document is created

Scenario: Verify Table of Objects insertion
  When an object is inserted, named ob1, and captioned c_ob1
  And another object is inserted, using different name and caption content
  Then several objects are inserted
  When the menu Insert-)Indexes and Tables-)Indexes and Tables... is selected
  Then the Indexes and Tables dialog pops up
  When a title is input and Table of Objects is selected from Type combo box
  Then Create from section is changed
  When some object types are checked and OK is pressed
  Then Table of Objects is inserted

Feature: AutoText Context Menu

Background: 
  Given the basic function of Auto Text is to be verified

Scenario: Verify Auto Text functionality
  When a new document is created
  And the menu Edit-)Auto Text is selected
  Then the Auto Text dialog pops up
  When a Category is selected in the list and the Auto Text button is clicked
  Then the context menu is shown
  When an Auto Text entry is selected in the list and the Auto Text button is clicked
  Then the context menu is shown
  When switching between Category and Auto Text entry, the context menu of Auto Text button is checked
  Then the context menu is correct

Feature: OOXML Underline Style

Background: 
  Given an Apache.org account is needed to get the sample document

Scenario: Check OOXML support with Underline style
  When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
  And it is opened in AOO
  Then it can be opened successfully
  When the character styles in both documents are checked
  Then it displays the same between MS Word and AOO Writer

Feature: Function Combine with Input and Mouse Selection

Background: 
  Given the application is launched

Scenario: Verify function combine by manual input and mouse selection
  When a new SC document is created
  And 'Data-)Validity...' is clicked
  Then the 'Validity' dialog pops up
  When 'Criteria' tab is switched and 'Cell range' is selected from 'Allow'
  And the 'Shrink' button is clicked
  Then the shrink window pops up
  When a legal value is directly input into shrink window and the 'Shrink' button is clicked
  Then the shrink window closes and switches back to 'Validity' dialog
  When the 'OK' button in the 'Validity' dialog is clicked
  Then the operation is completed correctly
