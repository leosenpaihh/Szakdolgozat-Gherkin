# Cluster: 6
# AI: GEMINI
# Tesztesetek száma: 29

Feature: OOXML PowerPoint Basic Emphasis Animation Support

Background:
Given I have an active apache.org account
And I have access to the svn repository at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

Scenario Outline: Verify basic emphasis animation effect in AOO Impress
When I open the sample document <filename> in MS PowerPoint 2007
And I play the presentation in MS PowerPoint 2007
And I open the same document in AOO Impress
And I play the presentation in AOO Impress
Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress

Examples:
| filename                               |
| FFCMS2007FFCSD_Animation_Desaturate0010.pptx |
| FFCMS2007FFCSD_Animation_Darken0010.pptx     |
| FFCMS2007FFCSD_Animation_Lighten0010.pptx    |
| FFCMS2007FFCSD_Animation_FlashBulb0010.pptx  |
| FFCMS2007FFCSD_Animation_Blast0010.pptx      |
| FFCMS2007FFCSD_Animation_Blink0010.pptx      |
| FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx |
| FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx    |
| FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx    |
| FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx   |
| FFCMS2007FFCSD_Animation_Teeter0010.pptx     |
| FFCMS2007FFCSD_Animation_ 70.pptx            |
| FFCMS2007FFCSD_Animation_ 75.pptx            |
| FFCMS2007FFCSD_Animation_ 65.pptx            |
| FFCMS2007FFCSD_Animation_ 35.pptx            |
| FFCMS2007FFCSD_Animation_ 25.pptx            |
| FFCMS2007FFCSD_Animation_Flicker0010.pptx    |
| FFCMS2007FFCSD_Animation_Fold0010.pptx       |
| FFCMS2007FFCSD_Animation_ 30.pptx            |
| FFCMS2007FFCSD_Animation_ 10.pptx            |
| FFCMS2007FFCSD_Animation_ 40.pptx            |
| FFCMS2007FFCSD_Animation_ 45.pptx            |
| FFCMS2007FFCSD_Animation_ 15.pptx            |
| FFCMS2007FFCSD_Animation_ 20.pptx            |
| FFCMS2007FFCSD_Animation_ 55.pptx            |
| FFCMS2007FFCSD_Animation_ 60.pptx            |
| FFCMS2007FFCSD_Animation_ 50.pptx            |