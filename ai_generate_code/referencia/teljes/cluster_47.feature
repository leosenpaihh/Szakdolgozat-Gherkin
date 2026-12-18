# Cluster: 47
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 47

# Source: AOOTest-302_Create_Bire_Chart_in_SC.html
    Scenario: AOOTest-302 Create Bire Chart in SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select these data and from menu 'Insert-)Chart' and then click 'Finish' button
        Then A default Normal Column chart is created.
        When Double click chart to make sure chant is in edit mode.
        Then Chart type is changed.
        When Change Chart Type from 'Column Stacked' to 'Percent Stacked'
        Then Chart type is changed.
        When For 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option.
        Then Simple Box:
        When Repeat step 5, select 'Simple' select 'Cylinder' and click 'OK'
        Then Simple Cylinder:
        When Repeat step 5, select 'Simple' select 'Cone' and click 'OK'
        Then Simple Cone:
        When Repeat step 5, select 'Simple' select 'Pyramid' and click 'OK'
        Then Simple Pyramid:

# Source: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
    Scenario: AOOTest-304 20121024 Create Column Chart in SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select these data and from menu 'Insert-)Chart' and then click 'Finish' button
        Then A default Normal Column chart is created.
        When Double click chart to make sure chant is in edit mode.
        Then Chart type is changed.
        When Change Chart Type from 'Column Stacked' to 'Percent Stacked'
        Then Chart type is changed.
        When For 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option.
        Then Simple Box:
        When Repeat step 5, select 'Simple' select 'Cylinder' and click 'OK'
        Then Simple Cylinder:
        When Repeat step 5, select 'Simple' select 'Cone' and click 'OK'
        Then Simple Cone:
        When Repeat step 5, select 'Simple' select 'Pyramid' and click 'OK'
        Then Simple Pyramid:

# Source: AOOTest-303_Create_Column_Chart_in_SC.html
    Scenario: AOOTest-303 Create Column Chart in SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select these data and from menu 'Insert-)Chart' and then click 'Finish' button
        Then A default Normal Column chart is created.
        When Double click chart to make sure chant is in edit mode.
        Then Chart type is changed.
        When Change Chart Type from 'Column Stacked' to 'Percent Stacked'
        Then Chart type is changed.
        When For 3D chart
        When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option.
        Then Simple Box:
        When Repeat step 5, select 'Simple' select 'Cylinder' and click 'OK'
        Then Simple Cylinder:
        When Repeat step 5, select 'Simple' select 'Cone' and click 'OK'
        Then Simple Cone:
        When Repeat step 5, select 'Simple' select 'Pyramid' and click 'OK'
        Then Simple Pyramid:
