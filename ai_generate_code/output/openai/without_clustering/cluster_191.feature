# Cluster: 191
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-633_Chart_Create_Stack_Smooth.html
Feature: Create Chart in Impress

  Background:
    Given I have opened Impress

  Scenario: Create a stacked smooth lines chart
    When I create a chart of all types
    And I stack the series
    And I apply smooth lines
    Then I should see the chart created successfully

# Source: AOOTest-631_Chart_Create_3D.html
Feature: Create 3D Type Chart in Writer

  Background: 
    Given I start a Writer document 

  Scenario: Create all 3D type charts
    When I create all 3D type charts in Writer using default variables
    And I save the document and open it again
    Then the charts should show up with no change

# Source: AOOTest-632_Chart_Create_AllType_Default2.html
Feature: Chart Creation in Writer

  Background:
    Given I am on the Writer application

  Scenario: Create all type chart in Writer with default variable
    When I create a chart of all types using the default settings
    Then the chart should be successfully created

