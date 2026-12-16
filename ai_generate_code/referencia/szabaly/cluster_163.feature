# Cluster: 163
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 163

# Source: AOOTest-173_PureText-Rotation_and_Scale_Width.html
    Scenario: AOOTest-173 PureText-Rotation and Scale Width
        Given new a writer document
        When input some text,and set rotation 0 degree,scale width is 150%
        When repeat step 2 for 2 times,and set rotation 90 degree,270 degree
        When save to odt,close and reopen to check the rotation degree and scale width
        When save to doc,close and reopen to check the rotation degree and scale width
        When close AOO
        Then close successfully
