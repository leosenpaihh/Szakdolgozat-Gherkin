# Csoport: 3
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
# Teszt: AOOTest-97_Table-Shadow.html
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html

Feature: AOO Test Cases

Scenario: AOOTest-2045 Text Input Field Selection of Input Fields
  Given Open AOO
  When Start AOO Writer
  Then Start Successfully
  When Create a new field by "Create->Field->Others..."
  Then The reference was inserted in Frame successfully
  When Select the input field text selection
  Then The complete Input Field can be added to the text selection

Scenario: AOOTest-293 Chart Context Contrast schema is inherited
  Given Go to Control Panel - Accessibility Options. On the Display tab, check the option 'Use High Contrast'. Click the 'Settings' button and select the high contrast scheme 'High Contrast White'. Click the OK button and then the Apply button
  When New a sc document and create some data
  And Using the data create a chart
  Then Check Bubble chart icon inherit high contrast scheme 'High Contrast White'
  When Double click the chart, enter edit mode
  And Random select a chart element and right click mouse
  Then Check context menu inherit high contrast scheme 'High Contrast White'
  And Check the sensitive toolbar
  Then It can inherit current high contrast scheme
  When Repeat step 3-5
  Then To check the high contrast scheme 'High Contrast Black(Extra Large)' is inherited
  When Repeat step 3-5
  Then To check the system color scheme with Extra Large Font size can be inherited
  And Manual
  Then Importance:

Scenario: AOOTest-1802 Animation Emphasis Basic Bold Reveal Effect
  Given Need apache.org account to get sample document
  When Open the sample document FFCMS2007FFCSD_Animation_65.pptx from svn in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect
  And Open it in AOO
  Then It can be opened successfully
  When Play it by main menu (or press F5)
  Then It displays same between MS PowerPoint and AOO Impress

Scenario: AOOTest-2185 Create a Form Letter with the current document
  Given To create a form letter, you need a text document that contains fields for address data, and an address database. Then you combine or merge the address data and the text document to either print the letters or send them by e-mail
  When New a writer, choose Tools - Mail Merge Wizard
  Then You see the Mail Merge Wizard dialog
  When Select create a new document as the base for the mail merge document, and click Next button
  And Select Letter and click Next
  And On the next step of the wizard, click the Select Address List button to check that you are using the correct address list. Select an address block type, match the data fields if necessary, and click Next
  And Next follows the Create a salutation step. Deselect the Insert personalized salutation box. Under General salutation, select the salutation that you want on top of all letters
  When Click Next and finally Finish to create the mail merge
  Then create form letter successfully
  And Manual
  Then Importance:

Scenario: AOOTest-97 Table Shadow
  Given Open AOO
  When New a writer document
  Then new successfully
  When insert a table and set table shadow, include shadow width, shadow color, shadow location bottom right
  Then set successfully
  When repeat step 2 for 4 times, and set shadow location as bottom left, top right, top left, none
  Then set successfully
  When save to odt, close and reopen to check the tables shadow setting
  Then the tables setting is same with step2&3 setting
  When close AOO
  Then close successfully

Scenario: AOOTest-362 Data Subtotals Function StDevPpopulation
  Given Launch Application
  And Create a new spreadsheet document
  And Insert some data for Subtotals
  When Select the cell range that you want to calculate subtotals for. (The contents in the first row will be regarded as column labels)
  And Click 'Data-> Subtotals'
  Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value
  When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data
  And In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal
  And In the 'Use function' box, select the function 'StDevP(population)'
  And Click 'OK' button
  Then The subtotal result is displayed in hierarchy according to the 1st group option specified
  When Click the cell that contains the result of subtotal
  Then There is a formula =SUBTOTAL(8,...) shown in formula bar
