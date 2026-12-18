# Cluster: 86
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 86

# Source: AOOTest-1_Starting_AOO_on_a_Mac.html
    Scenario: AOOTest-1 Starting AOO on a Mac
        Given Open a Finder Window Dubble click on the OpenOffice.org app
        Then Apache OpenOffice should start properly
        When Open a Finder Window Select OpenOffice.org.app Press cmd + arrow down
        Then OpenOffice should start properly
        When Click on the OpenOffice.org.app at the Dock
        Then OpenOffice should start properly
