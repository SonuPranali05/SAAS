
report 53002 ItemLedgerEntry
{
    ApplicationArea = All;
    Caption = 'ItemLedgerEntry';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './SrcTsks/ItemLedgerEntryTesting.rdl';
    DefaultLayout = RDLC;
    dataset
    {
        dataitem(Item; Item)
        {
            column(No_; "No.")
            { }
            dataitem(ForSales; "Item Ledger Entry")
            {
                column(SQuantity; Quantity)
                {
                }

            }
            dataitem(ForPurchase; "Item Ledger Entry")
            {
                column(PQuantity; Quantity)
                {
                }
            }
        }


    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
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
}
