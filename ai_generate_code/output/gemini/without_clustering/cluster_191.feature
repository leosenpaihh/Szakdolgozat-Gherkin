# Cluster: 191
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-633_Chart_Create_Stack_Smooth.html
Feature: Create chart in Impress with stack series and smooth lines

Scenario: Create all types of charts with stack series and smooth lines
Given the user is in Impress
When the user creates all types of charts
Then the stack series option should be covered
And the smooth lines option should be covered

# Source: AOOTest-631_Chart_Create_3D.html
Feature: Create 3D charts in Writer

  Scenario: Create all 3D type charts in Writer
    Given I have started a Writer document
    When I create all 3D type charts using default variables
    And I save the document
    And I open the document again
    Then the charts should show up with no change

# Source: AOOTest-632_Chart_Create_AllType_Default2.html
Feature: Create all type chart in Writer

  Scenario: Create all type chart in Writer using default settings
    Given I have a Writer document open
    When I create all types of charts using default settings
    Then the charts should be created successfully in the Writer document

