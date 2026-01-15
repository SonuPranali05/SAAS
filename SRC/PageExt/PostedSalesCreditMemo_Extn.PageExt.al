pageextension 99910 PostedSalesCreditMemo_Extn extends "Posted Sales Credit Memo"
{
    layout
    {
        addafter("No. Printed")
        {
            field(billingreferenceno; Rec.billingreferenceno)
            {
                ApplicationArea = all;
            }
            field("Reason Code"; Rec."Reason Code")
            {
                ApplicationArea = ALL;
            }
            field("ZATCA QR Code TEXT"; Rec."ZATCA QR Code TEXT")
            {
                ApplicationArea = all;
                MultiLine = true;
            }
            field("QR Code"; Rec."ZATCA QR Code")
            {
                ApplicationArea = all;
            }
            field("QR Code Generation Date Time"; Rec."QR Code Generation Date Time")
            {
                ApplicationArea = All;
            }
            field("Invoice Note"; Rec."Invoice Note")
            {
                ApplicationArea = All;
            }
            field("PDFA3 embeddedxml filename"; Rec."PDFA3 embeddedxml filename")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(Print)
        {
            group(ZATCAActions)
            {
                action("Generate E-Invoice")
                {
                    ApplicationArea = All;
                    Caption = 'Generate E-Invoice';
                    ToolTip = 'Generate E-Invoice';
                    Image = Action;

                    trigger OnAction()
                    var
                        ZATCAeInvMgmt: Codeunit "ZATCA eInv Mgmt";
                        Error1: Label 'Acknowledgement is successfully done from fatoora Portal. You are not authorize to send again.';
                        DocType: Enum GlobalDocTypeCT;
                    begin
                        if Rec."QR Code Generation Date Time" <> 0DT then message('Warning : ' + Error1);
                        // IF Rec.billingreferenceno = '' THEN BEGIN
                        ZATCAeInvMgmt.SetDocument(DocType::"Credit Memo", Rec."No.", Rec."Location Code", Rec."Invoice Type");
                        ZATCAeInvMgmt.RUN();
                    //end;
                    End;
                }
                Action("ZATCA Sales Cr. Memo")
                {
                    ApplicationArea = ALL;

                    trigger OnAction()
                    var
                        ZATCASalesCRMemo: Record "Sales Cr.Memo Header";
                    begin
                        ZATCASalesCRMemo.RESET;
                        ZATCASalesCRMemo.SETRANGE("No.", Rec."No.");
                        REPORT.RUNMODAL(REPORT::"Sales Credit Memo GTIL", TRUE, TRUE, ZATCASalesCRMemo);
                    end;
                }
                Action("Download PDF A3 Invoice")
                {
                    ApplicationArea = ALL;

                    trigger OnAction()
                    var
                        einvmgnmt: codeunit 99903;
                    begin
                        if Rec."ZATCA Processed" = true then begin
                            clear(einvmgnmt);
                            einvmgnmt.GeneratePDFBase64_GetPDFA3Base64(Rec."No.", globaldoctypect::"Credit Memo");
                        end
                        else
                            error('Action Aborted, Credit Memo has not been Integrated with ZATCA yet');
                    end;
                }
                action("ZATCA QR Code")
                {
                    ApplicationArea = All;
                    Caption = 'ZATCA QR Code';
                    ToolTip = 'ZATCA QR Code';
                    Image = Action;
                    Visible = False;

                    trigger OnAction()
                    var
                        ZatcaEventMgmt: Codeunit "ZATCA eInv Mgmt";
                    begin
                        ZatcaEventMgmt.ZATCAQRCodeGenerator(rec."No.");
                    End;
                }
                action(ViewEInvoiceLog)
                {
                    ApplicationArea = All;
                    Caption = 'View EInvoice Log';
                    ToolTip = 'View EInvoice Log';
                    Image = Action;
                    RunObject = Page "ZATCA eInvoice Log Entries";
                    RunPageLink = "Document No."=FIELD("No.");
                }
            }
        }
        addafter(Category_New)
        {
            group(ZATCA)
            {
                actionref(ZATCA2; "Generate E-Invoice")
                {
                }
                actionref(zatca3; "Download PDF A3 Invoice")
                {
                }
                actionref(zatca8; "ZATCA Sales Cr. Memo")
                {
                }
                actionref(zatca4; ViewEInvoiceLog)
                {
                }
            }
        }
    }
}
