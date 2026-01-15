page 99908 "ZATCA Role Center1"
{
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(General)
            {
                part("ZATCA B2B Activities"; "ZATCA B2B Activities")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    actions
    {
        area(creation)
        {
            action(ZATCASetp)
            {
                Caption = 'ZATCA Integration SetUp';
                Image = Setup;
                RunObject = Page "ZATCA E-Invoice Setup";
                ApplicationArea = All;
            }
            // action(ZATCAB2BeInvoiceReference)
            // {
            //     Caption = 'ZATCA eInvoice Reference List';
            //     Image = ReferenceData;
            //     RunObject = Page "ZATCA eInvoice Reference";
            //     ApplicationArea = All;
            // }
            action(ZATCAB2BeInvoiceLogEntries)
            {
                Caption = 'ZATCA eInvoice Log Entries';
                Image = Ledger;
                RunObject = Page "ZATCA eInvoice Log Entries";
                ApplicationArea = All;
            }
        }
    }
}
