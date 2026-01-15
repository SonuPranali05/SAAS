namespace SAAS.SAAS;
using Microsoft.Sales.Posting;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;

codeunit 53001 Task1_EventSubscriber
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeReleaseSalesDocument, '', false, false)]
    local procedure OnBeforeReleaseSalesDocument(SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        RecCustomer: Record Customer;
    begin

        If RecCustomer.get(SalesHeader."Sell-to Customer No.") then
            If (RecCustomer."Strict Credit Block" = true) and (RecCustomer.Balance > RecCustomer."Credit Limit (LCY)")
            then
                Error('Customer exceeds credit limit. Shipment blocked');
    end;
}
