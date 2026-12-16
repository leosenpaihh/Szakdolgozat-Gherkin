# Cluster: 172
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 172

# Source: AOOTest-247_Graphic_bullet-Export_Import.html
    Scenario: AOOTest-247 Graphic bullet-Export Import
        Given open the sample in MS word 2003
        When do some operation,as delete\modify\insert\increase indent\decrease indent
        When close it and reopen it with symphony
        When repeat step 2
        When save it in *.odt type and reopen it with symphony
        When repeat step 2
        When save it in *.doc type and reopen it with symphony
        When repeat step 2
        When save it in *.doc type,and reopen it with MS word 2003
        When close it and reopen with symphony
        Then can open the sample file,and all bullets display well
