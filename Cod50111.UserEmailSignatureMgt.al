
namespace FeatureExplore.FeatureExplore;

using System.Email;

codeunit 50111 "User Email Signature Mgt."
{
    // Insert signature BEFORE the Email Editor opens.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::Email, 'OnBeforeOpenEmailEditor', '', false, false)]
    local procedure AddSignatureBeforeEmailEditor(var EmailMessage: Codeunit "Email Message"; IsNewEmail: Boolean)
    begin
        ApplyUserSignature(EmailMessage);
    end;


    // Fallback: Ensure signature exists before sending.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::Email, 'OnBeforeSendEmail', '', false, false)]
    local procedure AddSignatureBeforeSending(var EmailMessage: Codeunit "Email Message")
    begin
        ApplyUserSignature(EmailMessage);
    end;


    // Handle reply operations as well.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::Email, 'OnBeforeReplyEmail', '', false, false)]
    local procedure AddSignatureBeforeReply(var EmailMessage: Codeunit "Email Message")
    begin
        ApplyUserSignature(EmailMessage);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Mail Management", 'OnSendViaEmailModuleOnBeforeOpenInEditorModally', '', false, false)]
    local procedure AddSignatureBeforeMailModuleEditor(EmailScenario: Enum "Email Scenario"; var TempEmailAccount: Record "Email Account" temporary; var Message: Codeunit "Email Message"; var HideMailDialog: Boolean)
    begin
        ApplyUserSignature(Message);
    end;


    // Main signature processing procedure.

    procedure ApplyUserSignature(var EmailMessage: Codeunit "Email Message")
    var
        UserEmailSignature: Record "User Email Signature";
        SignatureHtml: Text;
        EmailBody: Text;
        SignatureMarker: Label '<span style="display:none">BC_USER_SIGNATURE_MARKER</span>', Locked = true;
    begin
        if not UserEmailSignature.Get(UserId()) then
            exit;

        if not UserEmailSignature.Enabled then
            exit;

        SignatureHtml := GetSignatureHtml(UserEmailSignature);

        if SignatureHtml = '' then
            exit;

        EmailBody := EmailMessage.GetBody();

        // Prevent duplicate signature insertion.
        if StrPos(EmailBody, 'BC_USER_SIGNATURE_MARKER') > 0 then
            exit;

        // Also check whether the signature content already exists.
        if StrPos(EmailBody, SignatureHtml) > 0 then
            exit;

        // Enable HTML formatting only for empty emails.
        if not EmailMessage.IsBodyHTMLFormatted() then begin
            if EmailBody <> '' then
                exit;

            EmailMessage.SetBodyHTMLFormatted(true);
        end;

        // Append signature.
        if EmailBody <> '' then
            EmailMessage.AppendToBody('<br>');

        EmailMessage.AppendToBody(
            SignatureMarker + SignatureHtml);
    end;


    // Read HTML signature from the BLOB field.
    local procedure GetSignatureHtml(
        UserEmailSignature: Record "User Email Signature"): Text
    var
        InStr: InStream;
        HtmlLine: Text;
        HtmlContent: Text;
    begin
        UserEmailSignature.CalcFields("HTML Signature");

        if not UserEmailSignature."HTML Signature".HasValue() then
            exit('');

        UserEmailSignature."HTML Signature".CreateInStream(
            InStr,
            TextEncoding::UTF8);

        // Read the complete BLOB, including multiple lines.
        while not InStr.EOS do begin
            Clear(HtmlLine);
            InStr.ReadText(HtmlLine);

            HtmlContent += HtmlLine;

            if not InStr.EOS then
                HtmlContent += ' ';
        end;

        exit(HtmlContent);
    end;

}
