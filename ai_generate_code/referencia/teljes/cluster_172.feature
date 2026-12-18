# Cluster: 172
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 172

# Source: AOOTest-247_Graphic_bullet-Export_Import.html
    Scenario: AOOTest-247 Graphic bullet-Export Import
        Given open the sample in MS word 2003
        Then can open the sample file,and all bullets display well
        When do some operation,as delete\modify\insert\increase indent\decrease indent
        Then can execute correctly
        When close it and reopen it with symphony
        Then can open the sample file,and all bullets display well
        When repeat step 2
        Then ditto
        When save it in *.odt type and reopen it with symphony
        Then can open the sample file,and all bullets display well
        When repeat step 2
        Then ditto
        When save it in *.doc type and reopen it with symphony
        Then can open the sample file,and all bullets display well
        When repeat step 2
        Then ditto
        When save it in *.doc type,and reopen it with MS word 2003
        Then can open the sample file,and all bullets display well
        When close it and reopen with symphony
        Then can open the sample file,and all bullets display well
