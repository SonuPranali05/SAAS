page 99901 "ZATCA eInvoice Log Entries"
{
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "ZATCA eInvoice Log Entry";
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = all;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = all;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = all;
                }
                field("Log Date"; Rec."Log Date")
                {
                    ApplicationArea = all;
                }
                field("Log Time"; Rec."Log Time")
                {
                    ApplicationArea = all;
                }
                field("Invoice Hash"; Rec."Invoice Hash")
                {
                    ApplicationArea = all;
                }
                field(UUID; Rec.UUID)
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
                field(InvoiceStatus; Rec.InvoiceStatus)
                {
                    ApplicationArea = all;
                }
                field("Response Text1"; Rec."Response Text1")
                {
                    ApplicationArea = All;
                }
                field("Response Text2"; Rec."Response Text2")
                {
                    ApplicationArea = All;
                }
            /*
                field(Request; Rec.Request)
                {
                }
                field(Response; Rec.Response)
                {
                }
                */
            }
        }
    }
    actions
    {
        area(creation)
        {
            action(ShowDocument)
            {
                Caption = 'Show Document';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalesInvoice: Record "Sales Invoice Header";
                    SalesCrMemo: Record "Sales Cr.Memo Header";
                    SalesInvoicePage: Page "Posted Sales Invoice";
                    SalesCrMemoPage: Page "Posted Sales Credit Memo";
                begin
                    SalesInvoice.RESET;
                    IF SalesInvoice.GET(Rec."Document No.")THEN begin
                        SalesInvoicePage.SetRecord(SalesInvoice);
                        SalesInvoicePage.Run();
                    end;
                    SalesCrMemo.RESET;
                    IF SalesCrMemo.GET(Rec."Document No.")THEN begin
                        SalesCrMemoPage.SetRecord(SalesCrMemo);
                        SalesCrMemoPage.Run();
                    end;
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
    //RequestTxt := Rec.GetRequestText;
    //ResponseTxt:= Rec.GetResponseText;
    end;
    var RequestTxt: Text;
    ResponseTxt: Text;
}
