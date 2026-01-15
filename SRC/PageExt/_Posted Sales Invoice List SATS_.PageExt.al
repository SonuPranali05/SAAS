pageextension 50024 "Posted Sales Invoice List SATS" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Currency Code")
        {
            field("Customer Contact No."; Rec."Customer Contact No.")
            {
                ApplicationArea = All;
                Caption = 'Customer Contact No.';
                ToolTip = 'Specifies the value of the customer contact number in case of cash customer';
            }
            field("Invoice No. (Cosys)"; Rec."Invoice No. (Cosys)")
            {
                ApplicationArea = All;
                Caption = 'Invoice No. (Cosys)';
            //ToolTip = 'Specifies the value of the customer contact number in case of cash customer';
            }
        }
    }
    trigger OnOpenPage()
    var
        myInt: Integer;
    begin
        //RT_22112024++
        CustomerCodeMapping.RESET;
        CustomerCodeMapping.SetRange("User Id", UserId); //Changed from DBUserid to user id_PG_30122024
        IF CustomerCodeMapping.FINDFIRST THEN begin
            Rec.FilterGroup(100);
            REC.SetFilter("User ID", UserId); //Changed from DBUserid to user id_PG_30122024
            Rec.FilterGroup(0);
        end //RT_22112024--
    end;
    var CustomerCodeMapping: Record "Customer Code Mapping Master";
}
