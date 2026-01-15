

pageextension 50001 SalesOrder_List extends "Sales Order List"
{
    actions
    {
        modify(Release)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
                SalesHeader: Record "Sales Header";
                RecCustomer: Record Customer;
            begin
                RecCustomer.CalcFields("Balance (LCY)");
                If RecCustomer.get(Rec."Sell-to Customer No.") then
                    If (RecCustomer."Strict Credit Block" = true) and (RecCustomer."Balance (LCY)" > RecCustomer."Credit Limit (LCY)")
                    then
                        Error('Customer exceeds credit limit. Shipment blocked');
            end;
        }
    }
}
