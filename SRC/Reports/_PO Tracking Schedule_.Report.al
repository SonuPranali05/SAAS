report 50020 "PO Tracking Schedule"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = './SRC/Report/RDL/POTrackingSchedule.rdl';
    Caption = 'PO Tracking Shedule SATS';

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = SORTING("No.")WHERE("Document Type"=CONST(Order));

            //RequestFilterFields = "Posting Date", "No.";
            column(PONo_; "No.")
            {
            }
            column(Buy_from_Vendor_Name; "Buy-from Vendor Name")
            {
            }
            column(Posting_Description; "Posting Description")
            {
            }
            column(Amount; Amount)
            {
            }
            column(Amount_Including_VAT; "Amount Including VAT")
            {
            }
            column(Requested; "Your Reference")
            {
            }
            column(Station; "Location Code")
            {
            }
            column(VATAmountPO; VATAmountPO)
            {
            }
            column(PO_Date; "Posting Date")
            {
            }
            column(POComments; POComments)
            {
            }
            column(GRNDatePO; GRNDatePO)
            {
            }
            column(InvoiceNO; InvoiceNO)
            {
            }
            column(SRNo; SRNo)
            {
            }
            trigger OnPreDataItem()
            begin
                Clear(VATAmountPO);
                Clear(GRNDatePO);
                Clear(POComments);
                Clear(APOComments);
                if PONoFilter <> '' then SetRange("No.", PONoFilter);
                if DateFilter <> '' then SetFilter("Posting Date", DateFilter);
            end;
            trigger OnAfterGetRecord()
            var
                PurchComment: Record "Purch. Comment Line";
                PurchRecptHeader: Record "Purch. Rcpt. Header";
            begin
                POComments:='';
                PaymentComment:='Not Paid';
                VATAmountPO:="Amount Including VAT" - Amount;
                PurchComment.Reset();
                PurchComment.SetRange("Document Type", PurchComment."Document Type"::Order);
                PurchComment.SetRange("No.", "Purchase Header"."No.");
                if PurchComment.FindSet()then repeat POComments:=POComments + '' + PurchComment.Comment;
                    until PurchComment.Next() = 0;
                PurchRecptHeader.Reset();
                PurchRecptHeader.SetRange("Order No.", "No.");
                if PurchRecptHeader.FindFirst()then GRNDatePO:=PurchRecptHeader."Posting Date";
                SRNo:=SRNo + 1;
            end;
        }
        dataitem("Purchase Header Archive"; "Purchase Header Archive")
        {
            DataItemTableView = SORTING("No.")WHERE("Document Type"=CONST(Order));

            column(APONo_; "No.")
            {
            }
            column(APOBuy_from_Vendor_Name; "Buy-from Vendor Name")
            {
            }
            column(APOPosting_Description; "Posting Description")
            {
            }
            column(APOAmount; Amount)
            {
            }
            column(APOAmount_Including_VAT; "Amount Including VAT")
            {
            }
            column(APORequested; "Your Reference")
            {
            }
            column(APOStation; "Location Code")
            {
            }
            column(APOVATAmountPO; VATAmountPO)
            {
            }
            column(APO_Date; "Posting Date")
            {
            }
            column(APOComments; APOComments)
            {
            }
            column(GRNDateAPO; GRNDateAPO)
            {
            }
            column(PaymentComment; PaymentComment)
            {
            }
            column(APOInvoiceNO; APOInvoiceNO)
            {
            }
            column(ArchiveAvailable; ArchiveAvailable)
            {
            }
            column(SRNoAPO; SRNoAPO)
            {
            }
            trigger OnPreDataItem()
            begin
                if PONoFilter <> '' then SetRange("No.", PONoFilter);
                if DateFilter <> '' then SetFilter("Posting Date", DateFilter);
                Clear(VATAmountAPO);
                Clear(APOComments);
                Clear(GRNDateAPO);
                Clear(APOInvoiceNO);
            end;
            trigger OnAfterGetRecord()
            var
                PurchComment: Record "Purch. Comment Line";
                PurchRecptHeader: Record "Purch. Rcpt. Header";
                VendorLedEntry: Record "Vendor Ledger Entry";
                PurchInvHeader: Record "Purch. Inv. Header";
            begin
                if "No." <> '' then ArchiveAvailable:=true
                else
                    ArchiveAvailable:=false;
                VATAmountAPO:="Amount Including VAT" - Amount;
                APOComments:='';
                PurchComment.Reset();
                PurchComment.SetRange("Document Type", PurchComment."Document Type"::Order);
                PurchComment.SetRange("No.", "No.");
                if PurchComment.FindSet()then repeat APOComments:=APOComments + '' + PurchComment.Comment;
                    until PurchComment.Next() = 0;
                PaymentComment:='Not Paid';
                PurchRecptHeader.Reset();
                PurchRecptHeader.SetRange("Order No.", "No.");
                if PurchRecptHeader.FindFirst()then GRNDateAPO:=PurchRecptHeader."Posting Date";
                APOInvoiceNO:='';
                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("Order No.", "No.");
                if PurchInvHeader.FindFirst()then begin
                    APOInvoiceNO:=PurchInvHeader."No.";
                    VendorLedEntry.Reset();
                    VendorLedEntry.SetRange("Document No.", PurchInvHeader."No.");
                    VendorLedEntry.SetRange("Entry No.", PurchInvHeader."Vendor Ledger Entry No.");
                    if VendorLedEntry.FindFirst()then if VendorLedEntry.Open then PaymentComment:='Not Paid'
                        else
                            PaymentComment:='Paid';
                end;
                SRIncr+=1;
                //SRNoAPO := SRNo + 1;
                SRNoAPO:=SRNo + SRIncr;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Fileters)
                {
                    field(PO_No; PONoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'PO No.';
                    }
                    field(DateFilter; DateFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Date Filter';
                    }
                }
            }
        }
        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var VATAmountPO: Decimal;
    VATAmountAPO: Decimal;
    GRNDatePO: Date;
    GRNDateAPO: Date;
    InvoiceNO: Code[30];
    APOInvoiceNO: Code[30];
    POComments: Text[150];
    APOComments: Text[150];
    PaymentComment: Text[30];
    VendorInvoiceNo: Code[30];
    ArchiveAvailable: Boolean;
    SRNo: Integer;
    SRNoAPO: Integer;
    PONoFilter: Code[40];
    DateFilter: Text;
    SRIncr: Integer;
}
