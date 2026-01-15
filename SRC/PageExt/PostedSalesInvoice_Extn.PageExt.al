pageextension 99907 PostedSalesInvoice_Extn extends "Posted Sales Invoice"
{
    layout
    {
        addafter("No. Printed")
        {
            field(billingreferenceno; Rec.billingreferenceno)
            {
                ApplicationArea = all;
            }
            field("ZATCA QR Code Text"; Rec."ZATCA QR Code Text")
            {
                ApplicationArea = all;
                MultiLine = true;
            }
            field("QR_Code"; Rec."ZATCA QR Code")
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
            field("Invoice Type"; Rec."Invoice Type")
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
        addafter("&Invoice")
        {
            group(ZATCAAction)
            {
                action("Generate E-Invoice")
                {
                    ApplicationArea = All;
                    Caption = 'Generate E-Invoice';
                    ToolTip = 'Generate E-Invoice';
                    Image = Action;

                    //Promoted = true;
                    trigger OnAction()
                    var
                        ZATCAeInvMgmt: Codeunit "ZATCA eInv Mgmt";
                        Error1: Label 'Acknowledgement is successfully done from fatoora Portal. You are not authorize to send again.';
                        DocType: Enum GlobalDocTypeCT;
                    begin
                        if Rec."QR Code Generation Date Time" <> 0DT then message('Warning : ' + Error1);
                        ZATCAeInvMgmt.SetDocument(DocType::Invoice, Rec."No.", Rec."Location Code", Rec."Invoice Type");
                        ZATCAeInvMgmt.RUN();
                    end;
                }
                Action("ZATCA Sales VAT Invoice")
                {
                    ApplicationArea = ALL;

                    trigger OnAction()
                    var
                        ZATCASalesInvoice: Record "Sales Invoice Header";
                    begin
                        ZATCASalesInvoice.RESET;
                        ZATCASalesInvoice.SETRANGE("No.", Rec."No.");
                        REPORT.RUNMODAL(REPORT::"Sales Invoice_GITL", TRUE, TRUE, ZATCASalesInvoice);
                    end;
                }
                Action("Download PDF A3 Invoice")
                {
                    ApplicationArea = ALL;

                    trigger OnAction()
                    var
                        ZATCASalesInvoice: Record "Sales Invoice Header";
                        einvmgnmt: codeunit 99903;
                        tofile: text;
                        txtEmbeddedpdfa3: text;
                        instr: InStream;
                        TempBlob: Codeunit "Temp Blob";
                        OutStr: OutStream;
                        Base64Convert: codeunit "Base64 Convert";
                    begin
                        if Rec."ZATCA Processed" = true then begin
                            clear(einvmgnmt);
                            tofile:=Rec."PDFA3 embeddedxml filename";
                            Rec.CalcFields("PDFA3 embeddedxml");
                            if Rec."PDFA3 embeddedxml".HasValue = true then begin
                                Rec."PDFA3 embeddedxml".CreateInStream(InStr);
                                instr.ReadText(txtEmbeddedpdfa3);
                                TempBlob.CreateOutStream(OutStr);
                                Base64Convert.FromBase64(txtEmbeddedpdfa3, OutStr);
                                TempBlob.CreateInStream(InStr);
                                DownloadFromStream(instr, 'Export PDF A3', '', 'All Files (*.*)|*.pdf', tofile);
                            end
                            else
                                einvmgnmt.GeneratePDFBase64_GetPDFA3Base64(Rec."No.", globaldoctypect::"Invoice");
                        end
                        else
                            error('Action Aborted, Invoice has not been Integrated with ZATCA yet');
                    end;
                }
                action("ZATCA QR Code")
                {
                    ApplicationArea = All;
                    Caption = 'ZATCA QR Code';
                    ToolTip = 'ZATCA QR Code';
                    Image = Action;
                    Visible = false;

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
                actionref(zatca6; "ZATCA Sales VAT Invoice")
                {
                }
                actionref(zatca4; ViewEInvoiceLog)
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.CalcFields("ZATCA QR Code");
    end;
}
