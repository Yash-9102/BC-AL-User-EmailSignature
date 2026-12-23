
namespace FeatureExplore.FeatureExplore;

page 50122 "User Email Signature"
{
    ApplicationArea = All;
    Caption = 'User Email Signature';
    PageType = Card;
    SourceTable = "User Email Signature";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Business Central user ID.';
                }

                field("User Name"; Rec."User Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user name.';
                }

                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All; 
                    ToolTip = 'Specifies whether the email signature is enabled.';
                }
            }

            group(HTMLFormattedBody)
            {
                Caption = 'Email Signature';

                field("Email Signature"; SignatureHtml)
                {
                    ApplicationArea = All;
                    Caption = 'Email Signature';
                    MultiLine = true;
                    ExtendedDatatype = RichContent;
                    ToolTip = 'Specifies the HTML email signature.';

                    trigger OnValidate()
                    begin
                        SaveSignatureToBlob();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        LoadSignatureFromBlob();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(SignatureHtml);
    end;

    local procedure SaveSignatureToBlob()
    var
        OutStr: OutStream;
    begin
        Clear(Rec."HTML Signature");

        Rec."HTML Signature".CreateOutStream(
            OutStr,
            TextEncoding::UTF8);

        OutStr.WriteText(SignatureHtml);

        Rec.Modify(true);
    end;


    local procedure LoadSignatureFromBlob()
    var
        InStr: InStream;
        HtmlLine: Text;
    begin
        Clear(SignatureHtml);

        Rec.CalcFields("HTML Signature");

        if not Rec."HTML Signature".HasValue() then
            exit;

        Rec."HTML Signature".CreateInStream(InStr, TextEncoding::UTF8);

        while not InStr.EOS do begin
            Clear(HtmlLine);
            InStr.ReadText(HtmlLine);

            SignatureHtml += HtmlLine;

            if not InStr.EOS then
                SignatureHtml += ' ';
        end;
    end;


    var
        SignatureHtml: Text;
}
