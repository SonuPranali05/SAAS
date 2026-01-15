report 50110 "Fixed Asset Register Report"
{
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'src\layouts\FixedAsset.rdl';
    Caption = 'Fixed Asset Register Report';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(FALedgerEntry; "FA Ledger Entry")
        {
            column(CompanyLogo; RecCompanyInformation.Picture)
            {
            }
            column(Scenarios; "FA Posting Type")
            {
            }
            column(AssetGL; "FA No.")
            {
            }
            column(CostCentre; "Global Dimension 1 Code")
            {
            }
            column(AssetClass; "FA Class Code")
            {
            }
            column(AssetDesc; RecFixAsset.Description)
            {
            }
            column(AssetDescArabic; RecFixAsset."Search Description")
            {
            }
            column(PurchaseDate; "Posting Date")
            {
            }
            column(PurchaseReturn; "Document Type")
            {
            }
            column(CostNetoffpurReturn; CostNetoffpurReturn)
            {
            }
            column(TransferBW; TransferBW)
            {
            }
            column(DisposalDate; RecFADepricationBook."Disposal Date")
            {
            }
            column(Disposal; RecDepreciationBook."Book Value on Disposal")
            {
            }
            column(CostofAsset; "Posting Date")
            {
            }
            column(ResidualValue; RecDepreciationBook."Salvage Value")
            {
            }
            column(Depreciableamount; RecDepreciationBook."Depreciable Basis")
            {
            }
            column(RevaluedAmount; RevaluedAmount)
            {
            }
            column(Usefullife; RecDepreciationBook."No. of Depreciation Years")
            {
            }
            column(CutoffDate; startDate)
            {
            }
            column(DepreciationDays; "No. of Depreciation Days")
            {
            }
            column(TotalDepDepreciation; TotalDepDepreciation)
            {
            }
            column(DepreciationDaysforDisposal; DepreciationDaysforDisposal)
            {
            }
            column(DepOnDisposal; DepOnDisposal)
            {
            }
            column(AccDepreciation; AccDepreciation)
            {
            }
            column(NetBookValue; RecDepreciationBook."Book Value")
            {
            }
            column(SR; SR)
            {
            }
            column(startDate; startDate)
            {
            }
            column(endDate; endDate)
            {
            }
            trigger OnAfterGetRecord()
            var
            begin
                SR:=SR + 1;
                RecFixAsset.Reset();
                RecFixAsset.SetRange("No.", "FA No.");
                If RecFixAsset.FindFirst()then;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetRange(RecFALedgerEntry."FA Posting Type", RecFALedgerEntry."FA Posting Type"::Depreciation);
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat TotalDepDepreciation:=TotalDepDepreciation + Amount;
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetRange(RecFALedgerEntry."FA Posting Category", RecFALedgerEntry."FA Posting Category"::Disposal);
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat DepreciationDaysforDisposal:=DepreciationDaysforDisposal + "No. of Depreciation Days";
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetRange(RecFALedgerEntry."FA Posting Category", RecFALedgerEntry."FA Posting Category"::Disposal);
                RecFALedgerEntry.SetRange(RecFALedgerEntry."FA Posting Type", RecFALedgerEntry."FA Posting Type"::Depreciation);
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat DepOnDisposal:=DepOnDisposal + Amount;
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetRange(RecFALedgerEntry."FA Posting Type", RecFALedgerEntry."FA Posting Type"::Depreciation);
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat AccDepreciation:=AccDepreciation + Amount;
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetRange(RecFALedgerEntry."FA Posting Type", RecFALedgerEntry."FA Posting Type"::"Acquisition Cost");
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat CostNetoffpurReturn:=CostNetoffpurReturn + Amount;
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetRange("Reclassification Entry", true);
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat TransferBW:=TransferBW + Amount;
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFALedgerEntry.Reset();
                RecFALedgerEntry.SetFilter(RecFALedgerEntry."FA Posting Type", '%1|%2', RecFALedgerEntry."FA Posting Type"::"Custom 1", RecFALedgerEntry."FA Posting Type"::"Custom 2");
                RecFALedgerEntry.SetRange(RecFALedgerEntry."Posting Date", startDate, endDate);
                If RecFALedgerEntry.FindSet()then begin
                    repeat RevaluedAmount:=RevaluedAmount + Amount;
                    until RecFALedgerEntry.Next() = 0;
                end;
                RecFADepricationBook.Reset();
                RecFADepricationBook.SetRange(RecFADepricationBook."FA No.", FALedgerEntry."FA No.");
                If RecFADepricationBook.FindFirst()then;
            // RecFADepricationBook.Reset();
            // RecFADepricationBook.SetRange(RecFADepricationBook."FA No.", FALedgerEntry."FA No.");
            // If RecFADepricationBook.FindFirst() then begin
            end;
        //end;
        //}
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    field(startDate; startDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                    }
                    field(endDate; endDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date';
                    }
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    trigger OnInitReport()
    begin
        RecCompanyInformation.CalcFields(Picture);
        RecCompanyInformation.Get();
    end;
    var RecCompanyInformation: Record "Company Information";
    RecFixAsset: Record "Fixed Asset";
    TotalDepDepreciation: Decimal;
    RecDepreciationBook: Record "FA Depreciation Book";
    SR: Integer;
    RecFALedgerEntry: Record "FA Ledger Entry";
    CostNetoffpurReturn: Decimal;
    TransferBW: Decimal;
    startDate: Date;
    endDate: Date;
    RecFADepricationBook: Record "FA Depreciation Book";
    RevaluedAmount: Decimal;
    DepreciationDaysforDisposal: Decimal;
    DepOnDisposal: Decimal;
    AccDepreciation: Decimal;
}
