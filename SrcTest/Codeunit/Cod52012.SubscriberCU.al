
// codeunit 52012 Subscriber_CU
// {
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
//     local procedure OnRunOnAfterPostSalesDoc(SalesInvHdrNo: Code[20])
//     var
//         SIH: Record "Sales Invoice Header";
//     begin

//         SalesOrderPosted(SIH.SystemId)
//     end;

// [ExternalBusinessEvent('salesorderposted', 'Sales order posted', 'Triggered when sales order has been posted', EventCategory::Sales)]
// [RequiredPermissions(PermissionObjectType::TableData, Database::"Sales Header", 'R')]
// procedure SalesOrderPosted(salesOrderId: Guid)
// begin

// end;

//var
// salesOrderId: GUID;
// customerName: Text;
// orderNumber: Text;



//}


