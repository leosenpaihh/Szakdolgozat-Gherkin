# Cluster: 186
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 186
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-796_Create_Column_Chart_in_SW.html
Feature: Create Column Chart in SW

  Scenario: Create a default Column chart and change chart type to Percent Stacked
    Given Launch AOO and create a SW document
    When From menu 'Insert->Object->Chart'
    Then A default Column chart is created
    When From menu 'Format->Chart Type...'
    Then Chart type is changed
    When Change Chart Type from 'Stacked' to 'Percent Stacked'
    Then Chart type is changed

  Scenario: 3D chart with Box shape
    Given Launch AOO and create a SW document
    When From menu 'Insert->Object->Chart'
    Then A default Column chart is created
    When From menu 'Format->Chart Type...'
    Then Chart type is changed
    When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed

  Scenario: 3D chart with Cylinder shape
    Given Launch AOO and create a SW document
    When From menu 'Insert->Object->Chart'
    Then A default Column chart is created
    When From menu 'Format->Chart Type...'
    Then Chart type is changed
    When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Cylinder' for 'Shape' option
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed

  Scenario: 3D chart with Cone shape
    Given Launch AOO and create a SW document
    When From menu 'Insert->Object->Chart'
    Then A default Column chart is created
    When From menu 'Format->Chart Type...'
    Then Chart type is changed
    When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Cone' for 'Shape' option
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed

  Scenario: 3D chart with Pyramid shape
    Given Launch AOO and create a SW document
    When From menu 'Insert->Object->Chart'
    Then A default Column chart is created
    When From menu 'Format->Chart Type...'
    Then Chart type is changed
    When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Pyramid' for 'Shape' option
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed
    When Select 'Simple'
    Then Chart type is changed
    When Select 'Realistic'
    Then Chart type is changed

