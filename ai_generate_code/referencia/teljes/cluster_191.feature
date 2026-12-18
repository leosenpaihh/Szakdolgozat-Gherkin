# Cluster: 191
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 191

# Source: AOOTest-633_Chart_Create_Stack_Smooth.html
    Scenario: AOOTest-633 Chart Create Stack Smooth
        Given Create all Type chart in Impress. stack series and smooth lines variable are covered
        Then the step should succeed

# Source: AOOTest-631_Chart_Create_3D.html
    Scenario: AOOTest-631 Chart Create 3D
        Given Start Writer document
        When Create all 3D Type chart in Writer. Variable using default.
        When Save the document and open it again
        Then Charts should show up with no change

# Source: AOOTest-632_Chart_Create_AllType_Default2.html
    Scenario: AOOTest-632 Chart Create AllType Default2
        Given Create all Type chart in Writer. Variable using default.
        Then the step should succeed
