
namespace FeatureExplore.FeatureExplore;
using System.Security.AccessControl;

table 50107 "User Email Signature"
{
    Caption = 'User Email Signature';
    DataClassification = CustomerContent;

    fields
    {
        field(2; "User ID"; Code[50])
        {
            Caption = 'User ID';
            ValidateTableRelation = false;
            TableRelation = User."User Name" where(State = const(Enabled));

            trigger OnValidate()
            var
                User: Record User;
            begin
                User.Reset();
                User.SetRange("User Name", "User ID");

                if User.FindFirst() then
                    "User Name" := User."Full Name"
                else
                    Clear("User Name");
            end;
        }

        field(3; "User Name"; Text[100])
        {
            Caption = 'User Name';
            Editable = false;
        }

        field(4; "HTML Signature"; Blob)
        {
            Caption = 'HTML Signature';
            SubType = Memo;
        }

        field(5; Enabled; Boolean)
        {
            Caption = 'Enabled';
        }
    }

    keys
    {
        key(PK; "User ID")
        {
            Clustered = true;
        }
    }
}
