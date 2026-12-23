namespace FeatureExplore.FeatureExplore;

page 50121 "User Email Signatures"
{
    ApplicationArea = All;
    Caption = 'User Email Signatures';
    PageType = List;
    SourceTable = "User Email Signature";
    CardPageId = "User Email Signature";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
                }
                field("User Name"; Rec."User Name")
                {
                    ToolTip = 'Specifies the value of the User Name field.', Comment = '%';
                }
                // field("HTML Signature"; Rec."HTML Signature")
                // {
                //     ToolTip = 'Specifies the value of the HTML Signature field.', Comment = '%';
                // }
                field(Enabled; Rec.Enabled)
                {
                    ToolTip = 'Specifies the value of the Enabled field.', Comment = '%';
                }
            }
        }
    }
}
