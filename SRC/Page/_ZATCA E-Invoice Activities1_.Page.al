page 99909 "ZATCA E-Invoice Activities1"
{
    Caption = 'ZATCA B2B Activities';
    PageType = CardPart;
    SourceTable = "ZATCA E-Invoice CUE";
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            cuegroup("Sales Invoices")
            {
                field("No. of Sales Invoices"; Rec."No. of Sales Invoices")
                {
                    ApplicationArea = all;
                }
                field("Pending Sales Invoices"; Rec."Pending Sales Invoices")
                {
                    ApplicationArea = all;
                }
                field("Processed Sales Invoices"; Rec."Processed Sales Invoices")
                {
                    ApplicationArea = all;
                }
            }
            cuegroup("Sales Cr Memos")
            {
                field("No. of Sales Cr Memos"; Rec."No. of Sales Cr Memos")
                {
                    ApplicationArea = all;
                }
                field("Pending Sales Cr Memos"; Rec."Pending Sales Cr Memos")
                {
                    ApplicationArea = all;
                }
                field("Processed Sales Cr Memos"; Rec."Processed Sales Cr Memos")
                {
                    ApplicationArea = all;
                }
            }
        // cuegroup("Service Invoices")
        // {
        //     field("No. of Service Invoices"; Rec."No. of Service Invoices")
        //     {
        //         ApplicationArea = all;
        //     }
        //     field("Pending Service Invoices"; Rec."Pending Service Invoices")
        //     {
        //         ApplicationArea = all;
        //     }
        //     field("Processed Service Invoices"; Rec."Processed Service Invoices")
        //     {
        //         ApplicationArea = all;
        //     }
        // }
        // cuegroup("Service Cr Memos")
        // {
        //     field("No. of Service Cr Memos"; Rec."No. of Service Cr Memos")
        //     {
        //         ApplicationArea = all;
        //     }
        //     field("Pending Service Cr Memos"; Rec."Pending Service Cr Memos")
        //     {
        //         ApplicationArea = all;
        //     }
        //     field("Processed Service Cr Memos"; Rec."Processed Service Cr Memos")
        //     {
        //         ApplicationArea = all;
        //     }
        // }
        }
    }
    actions
    {
    }
    trigger OnOpenPage()
    begin
        Rec.RESET();
        IF NOT Rec.GET()THEN BEGIN
            Rec.INIT();
            Rec.INSERT();
        END;
    end;
}
