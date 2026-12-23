namespace FeatureExplore.FeatureExplore;

using System.Email;

pageextension 50104 "Email Editor Ext." extends "Email Editor"
{
    actions
    {
        addafter("Send")
        {
            action(AddSignature)
            {
                Caption = 'Add Signature';
                ApplicationArea = All;
                PromotedCategory = Process;
                Promoted = true;
                Image = Signature;
                trigger OnAction()
                var
                    EmailMessage: Codeunit "Email Message";
                    SignatureMgt: Codeunit "User Email Signature Mgt.";
                begin
                    // Check that the Outbox record has a message ID.
                    if IsNullGuid(Rec.GetMessageId()) then
                        exit;

                    // Retrieve the email message created by the standard page.
                    if not EmailMessage.Get(Rec.GetMessageId()) then
                        exit;

                    // Insert the signature before the editor loads its body.
                    SignatureMgt.ApplyUserSignature(EmailMessage);
                end;
            }
        }
    }
}
