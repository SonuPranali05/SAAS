page 99900 "ZATCA E-Invoice Setup"
{
    PageType = Card;
    SourceTable = "ZATCA e-Invoice Setup";
    UsageCategory = Lists;
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("ZATCA Enabled"; Rec."ZATCA Enabled")
                {
                    ApplicationArea = all;
                }
                field(DeviceId; Rec.DeviceId)
                {
                    ApplicationArea = all;
                }
                field("Reporting Version"; Rec."Reporting Version")
                {
                    ApplicationArea = all;
                }
                field(vat; Rec.vat)
                {
                    ApplicationArea = All;
                }
            }
            group("ClearTax ZATCA URL's")
            {
                field("x-cleartax-auth-token"; Rec."x-cleartax-auth-token")
                {
                    ApplicationArea = All;
                }
                field("ClearTax eInvoice Generate API"; Rec."ClearTax eInvoice Generate API")
                {
                    ApplicationArea = all;
                }
                field("ClearTax PDFA3 Generate URL"; Rec."ClearTax PDFA3 Generate URL")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
    end;
    var
}
