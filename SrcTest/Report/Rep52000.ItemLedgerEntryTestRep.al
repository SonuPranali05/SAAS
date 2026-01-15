report 52000 ItemLedgerEntryTest_Rep
{
    ApplicationArea = All;
    Caption = 'ItemLedgerEntryTest_Rep';
    UsageCategory = ReportsAndAnalysis;
    //DefaultLayout = RDLC;
    DefaultLayout = Word;
    RDLCLayout = './SrcTest/Report/LAYOUT/ItemLedgerEntryTest.rdl';
    WordLayout = './SrcTest/Report/LAYOUT/ItemLedgerEntryTest.docx';
    //RDLCLayout = './SrcTest/Report/LAYOUT/ItemLedgerEntryTest.docx';
    dataset
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            column(Item_No_; "Item No.")
            { }
            column(Posting_Date; "Posting Date")
            { }
            column(Entry_Type; "Entry Type")
            { }
            column(Document_No_; "Document No.")
            { }
            column(Description; Description)
            { }
            column(Location_Code; "Location Code")
            { }
            column(Quantity; Quantity)
            { }
            column(RecCompInfoName; RecCompInfo.Name)
            { }
            column(RecCompInfoPicture; RecCompInfo.Picture)
            { }
            column(InclLogo; InclLogo)
            { }
        }

    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(InclLogo;
                    InclLogo)
                    {
                        Caption = 'Incl Comp Logo';
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    labels
    {
        PageNo = 'Page No.';
        BCReportName = 'Item Ledger Entry Analysis';
    }
    trigger OnPreReport()
    begin
        if InclLogo then begin
            RecCompInfo.get();
            RecCompInfo.CalcFields(RecCompInfo.Picture);
        end;
    end;

    var
        RecCompInfo: Record "Company Information";
        InclLogo: Boolean;

}
