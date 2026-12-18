# Csoport: 191
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-631_Chart_Create_3D.html
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html

Feature: Chart creation in Impress and Writer

Scenario: Create stacked and smooth charts in Impress
Given I am working in Impress
When I create all types of charts
And I apply stack series and smooth lines variables
Then the charts should be created successfully with applied settings

Scenario: Create 3D charts in Writer
Given I start a Writer document
When I create all 3D type charts using default variables
And I save the document
And I open the document again
Then the charts should show up with no change

Scenario: Create all chart types in Writer
Given I am working in a Writer document
When I create all types of charts using default variables
Then the charts should be created successfully
