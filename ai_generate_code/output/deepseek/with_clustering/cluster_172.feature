# Cluster: 172
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 172
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-247_Graphic_bullet-Export_Import.html
Feature: Graphic bullet export and import

Scenario: Export and import symphony document containing graphic bullets with MS Word 2003
Given the purpose is symphony document containing graphic bullets can be exported correctly into MS Word 2003 format
When open the sample in MS word 2003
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

