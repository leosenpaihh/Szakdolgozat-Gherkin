# Cluster: 191
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-633_Chart_Create_Stack_Smooth.html
Feature: Create Chart in Impress with Stack Series and Smooth Lines

Scenario: Create all chart types in Impress with stack series and smooth lines covered
  Given the user opens Impress and creates all chart types
  When the user enables stack series and smooth lines variables on the charts
  Then the charts are created successfully with stack series and smooth lines covered

# Source: AOOTest-631_Chart_Create_3D.html
Feature: Create all 3D type charts in Writer

Background:
Given a Writer document is open

Scenario: Create all 3D type charts and verify persistence after save and reopen
Given Start Writer document
When Create all 3D Type chart in Writer using default variable
And Save the document and open it again
Then Charts should show up with no change

# Source: AOOTest-632_Chart_Create_AllType_Default2.html
Feature: Chart creation in Writer

  Scenario: Create all type chart in Writer using default settings
    Given the Writer application is open
    When the user creates all type charts using default settings
    Then all type charts should be created successfully in Writer

