report 50007 PurchaseOrderTrackingReport
{
    ApplicationArea = All;
    Caption = 'Purchase Order Tracking Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    // DefaultLayout = Excel;
    RDLCLayout = './SRC/Report/RDL/PurchaseOrderTrackingReport.rdl';

    //ExcelLayout = './SRC/Report/RDL/PurchaseOrderTrackingReport.xlsx';
    dataset
    {
        dataitem(PurchaseOrderStag; "PurchaseOrder Tracking Staging")
        // {
        {
            // DataItemTableView = sorting("No.");
            //  DataItemTableView = sorting(Number) where(Number = const(1));
            //DataItemTableView = sorting(Number) where(Number = filter(1 ..));
            column(No; SrNo)
            {
            }
            column(Picture; RecCompanyInformation.Picture)
            {
            }
            column(PURCHASE_ORDER_NO; PurchaseOrderStag.No)
            {
            }
            column(Vendor_ID; PurchaseOrderStag."Pay-to Vendor No.")
            {
            }
            column(ORGANIZATION_NAME; PurchaseOrderStag."Pay-to Name")
            {
            }
            column(WORK_DESCRIPTION; PurchaseOrderStag."Posting Description")
            {
            }
            column(Amount; PurchaseOrderStag.Amount)
            {
            }
            column(VAT; ABS(PurchaseOrderStag.VAT))
            {
            }
            column(VALUE_WITH_VAT; PurchaseOrderStag."Amount Including VAT")
            {
            }
            column(ORDER_DATE; PurchaseOrderStag."Order Date")
            {
            }
            column(DELIVERY_DATE; PurchaseOrderStag."Delivery Date")
            {
            }
            column(STATION; PurchaseOrderStag.Station)
            {
            }
            column(INVOICE_NO; PurchaseOrderStag."Vendor Invoice No.")
            {
            }
            column(REQUESTED; PurchaseOrderStag.Requested)
            {
            }
            column(REMARKS; PurchaseOrderStag.Remark)
            {
            }
            column(CurrencyCode; PurchaseOrderStag.CurrecyCode)
            {
            }
        }
    }
    trigger OnPreReport()
    begin
        RecCompanyInformation.Reset;
        RecCompanyInformation.Get;
        RecCompanyInformation.CalcFields(RecCompanyInformation.Picture);
        Clear(PreviousDocNo);
        Clear(PreviousDocNo1);
        PTS.Reset();
        PTS.DeleteAll();
        PurchaseHeaderArchive.Reset();
        PurchaseHeaderArchive.SetRange(PurchaseHeaderArchive."Document Type", PurchaseHeaderArchive."Document Type"::Order);
        If PurchaseHeaderArchive.FindSet()then repeat If not(PurchaseHeaderArchive."No." = PreviousDocNo)then begin
                    PurchaseOrderStag.Init();
                    PurchaseHeaderArchive.CalcFields(Amount, "Amount Including VAT");
                    PurchaseOrderStag.No:=PurchaseHeaderArchive."No.";
                    PurchaseOrderStag."Pay-to Vendor No.":=PurchaseHeaderArchive."Buy-from Vendor No.";
                    PurchaseOrderStag."Pay-to Name":=PurchaseHeaderArchive."Buy-from Vendor Name";
                    // OrganizationName :=PurchaseHeaderArchive.
                    PurchaseOrderStag."Posting Description":=PurchaseHeaderArchive."Posting Description";
                    If PurchaseHeaderArchive."Currency Code" = '' then begin
                        RecGeneralLedgerSetup.Get();
                        PurchaseOrderStag.CurrecyCode:=RecGeneralLedgerSetup."LCY Code";
                    end
                    else
                        PurchaseOrderStag.CurrecyCode:=PurchaseHeaderArchive."Currency Code";
                    PurchaseOrderStag.Amount:=PurchaseHeaderArchive.Amount;
                    PurchaseOrderStag.VAT:=PurchaseHeaderArchive.Amount - PurchaseHeaderArchive."Amount Including VAT";
                    PurchaseOrderStag."Amount Including VAT":=PurchaseHeaderArchive."Amount Including VAT";
                    PurchaseOrderStag."Order Date":=PurchaseHeaderArchive."Order Date";
                    PurchaseOrderStag."Delivery Date":=PurchaseHeaderArchive."Document Date";
                    PurchaseOrderStag.Station:=PurchaseHeaderArchive."Location Code"; //Added by PG_101024_basedoutofrequirement
                    PurchaseOrderStag.Requested:=PurchaseHeaderArchive."Your Reference"; //Added by PG_101024_basedoutofrequirement
                    //POStation :=PurchaseHeaderArchive.
                    PurchaseOrderStag."Vendor Invoice No.":=PurchaseHeaderArchive."Vendor Invoice No.";
                    PurchaseOrderStag.Remark:=Format(PurchaseHeaderArchive.Status); //GITL_PG_04072024
                    PurchaseOrderStag.Insert();
                    PreviousDocNo:=PurchaseOrderStag.No;
                //PORequest :=
                //PORemark :=
                //   until PurchaseHeaderArchive.Next() = 0;
                end;
            until PurchaseHeaderArchive.Next() = 0;
        PTS.Reset();
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange(PurchaseHeader."Document Type", PurchaseHeader."Document Type"::Order);
        If PurchaseHeader.FindSet()then repeat if not(PTS.Get(PurchaseHeader."No."))then if not(PurchaseOrderStag.Get(PurchaseHeader."No."))then If not(PurchaseHeader."No." = PreviousDocNo1)then begin
                            PurchaseOrderStag.Init();
                            PurchaseHeader.CalcFields(Amount, "Amount Including VAT");
                            PurchaseOrderStag.No:=PurchaseHeader."No.";
                            PurchaseOrderStag."Pay-to Vendor No.":=PurchaseHeader."Buy-from Vendor No.";
                            PurchaseOrderStag."Pay-to Name":=PurchaseHeader."Buy-from Vendor Name";
                            // OrganizationName :=PurchaseHeaderArchive.
                            PurchaseOrderStag."Posting Description":=PurchaseHeader."Posting Description";
                            PurchaseOrderStag.Amount:=PurchaseHeader.Amount;
                            If PurchaseHeader."Currency Code" = '' then begin
                                RecGeneralLedgerSetup.Get();
                                PurchaseOrderStag.CurrecyCode:=RecGeneralLedgerSetup."LCY Code";
                            end
                            else
                                PurchaseOrderStag.CurrecyCode:=PurchaseHeader."Currency Code";
                            PurchaseOrderStag.VAT:=(PurchaseHeader.Amount - PurchaseHeader."Amount Including VAT");
                            PurchaseOrderStag."Amount Including VAT":=PurchaseHeader."Amount Including VAT";
                            PurchaseOrderStag."Order Date":=PurchaseHeader."Order Date";
                            //PurchaseOrderStag."Delivery Date" := PurchaseHeader."Document Date";
                            PurchaseOrderStag."Delivery Date":=PurchaseHeader."Invoice Received Date"; //Added by PG_101024_basedoutofrequirement
                            PurchaseOrderStag.Station:=PurchaseHeader."Location Code"; //Added by PG_101024_basedoutofrequirement
                            PurchaseOrderStag.Requested:=PurchaseHeader."Your Reference"; //Added by PG_101024_basedoutofrequirement
                            //POStation :=PurchaseHeaderArchive.
                            PurchaseOrderStag."Vendor Invoice No.":=PurchaseHeader."Vendor Invoice No.";
                            PurchaseOrderStag.Remark:=Format(PurchaseHeader.Status); //GITL_PG_04072024
                            PurchaseOrderStag.Insert();
                            PreviousDocNo1:=PurchaseHeader."No.";
                        end;
            //PORequest :=
            //PORemark :=
            until PurchaseHeader.Next() = 0;
        PurchaseOrderStag.SetCurrentKey(No);
        If PurchaseOrderStag.FindSet()then repeat Count1:=Count1 + 1;
                PurchaseOrderStag.SrNo:=Count1;
                PurchaseOrderStag.Modify();
            until PurchaseOrderStag.Next() = 0;
    end;
    var // SrNo: Integer;
    // DocNo: Code[20];
    // VendorId: Code[20];
    // WorkDesc: Text[100];
    // TotAmount: Decimal;
    // TotVat: Decimal;
    // TotAmtincVat: Decimal;
    // POOrderDate: Date;
    // PODeliveryDate: date;
    // POInvNo: Code[35];
    // RecPurchHeaderArch: Record "Purchase Header" temporary;
    PurchaseHeader: Record "Purchase Header";
    PurchaseHeaderArchive: Record "Purchase Header Archive";
    PTS: Record "PurchaseOrder Tracking Staging" temporary;
    PreviousDocNo: Code[20];
    PreviousDocNo1: Code[20];
    Count1: Integer;
    RecCompanyInformation: Record "Company Information";
    RecGeneralLedgerSetup: Record "General Ledger Setup";
}
