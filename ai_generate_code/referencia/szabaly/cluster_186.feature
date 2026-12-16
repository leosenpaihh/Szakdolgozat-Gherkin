# Cluster: 186
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 186

# Source: AOOTest-796_Create_Column_Chart_in_SW.html
    Scenario: AOOTest-796 Create Column Chart in SW
        Given Launch AOO and create a SW document.
        When From menu 'Insert-)Object-)Chart'
        When From menu 'Format-)Chart Type...'
        When Change Chart Type from 'Stacked' to 'Percent Stacked'
        When For 'Box' shape 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option.
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When For 'Cylinder' shape 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Cylinder' for 'Shape' option.
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When For 'Cone' shape 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Cone' for 'Shape' option.
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When For 'Pyramid' shape 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Pyramid' for 'Shape' option.
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        When Select 'Simple'
        When Select 'Realistic'
        Then Chart type is changed.
