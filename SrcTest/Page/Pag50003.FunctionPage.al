// // namespace SAAS.SAAS;
// // using Microsoft.Sales.Customer;

// page 50003 "Function Page"
// {
//     ApplicationArea = All;
//     Caption = 'Function Page';
//     PageType = Card;
//     UsageCategory = Lists;
//     layout
//     {
//         area(Content)
//         {
//             group(General)
//             {
//                 Caption = 'General';

//             }
//         }
//     }
//     actions
//     {
//         area(Processing)
//         {
//             action(SetPosition)
//             {
//                 trigger OnAction()
//                 begin
//                     IS := 'No.= Const(20001)';
//                     MyRecRef.Open(23);
//                     MyFieldRef := MyRecRef.Field(1);
//                     MyFieldRef.SetFilter('10000..20000');
//                     MyRecRef.FindLast;
//                     Message('First is %1,%2', MyRecRef.RecordId, MyRecRef.Field(2).Value());
//                     MyRecRef.SetPosition(IS);
//                     Message('Second is %1,%2', MyRecRef.RecordId, MyRecRef.Field(2).Value());
//                     IS := MyRecRef.GetPosition(true);
//                     Message('IS is %1', IS);
//                 end;
//             }
//             action(APIButton)
//             {

//                 Caption = 'Api Button';
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 begin
//                     APICU.RUNAPI();
//                 end;
//             }
//             action(CARAPIButton)
//             {

//                 Caption = 'Car Api Button';
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 begin
//                     CUCar.Run();
//                 end;
//             }
//             action(CARAPIMSButton)
//             {

//                 Caption = 'Car Api MS Button';
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 begin
//                     CUCar.Run();
//                 end;
//             }
//             action(CARAPIHTTPButton)
//             {

//                 Caption = 'Car Api HTTP Button';
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 begin
//                     CUCar.Run();
//                 end;
//             }
//             action(JSONFILE)
//             {

//                 Caption = 'JSONFILE';
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 begin
//                     CUJSONFILe.Run();
//                 end;
//             }
//             action(ConnectJira)
//             {
//                 Caption = 'jira';

//                 trigger OnAction()
//                 var
//                     httpClient: HttpClient;
//                     httpResponse: HttpResponseMessage;
//                     httpRequest: HttpRequestMessage;

//                 begin
//                     httpClient.DefaultRequestHeaders.Clear();
//                     httpClient.DefaultRequestHeaders.Add('Authorization', 'Basic ' + 'a3RjLWF1dG9tYXRlQGt0Yy5kZTpBVEFUVDN4RmZHRjBvbkc5OGJlVE9zcGxIcV9ZdjhmZmZjTE5ocmRsTWNrbFVlMjN4UGNzRzlXcEJyeDJJNExvbnFJZ2dRM3dzYzdsUzlmS25EaWx5Wnhwb01rWWwwNFhxOHUya1EwVWpiOVR4Vldma2UwbGhwbDhKMUVubjhuaFdpZDY3TzdWYVB5YlBlNHNMQUNzV0JEcXVSSnFMcEFockN1TEhZdHQzWGRrTFM0V1YyVnFyVTg9RDM1RjhEOTA=');

//                     httpClient.DefaultRequestHeaders.Add('Accept', 'application/json');

//                     httpRequest.Method := 'GET';
//                     httpRequest.SetRequestUri('https://ktc-gmbh.atlassian.net/rest/servicedeskapi/organization');
//                     //Below Test code by KTC - Pranali_11082025
//                     if httpClient.Get('https://ktc-gmbh.atlassian.net', httpResponse) then begin
//                         Message('Status: %1', httpResponse.HttpStatusCode);
//                     end else
//                         Error('Failed to send request.', GetLastErrorText());
//                 end;
//             }
//         }
//     }
//     var
//         IS: Text;
//         MyRecRef: RecordRef;
//         RecCust: Record Customer;
//         MyFieldRef: FieldRef;
//         APICU: Codeunit APICodeunit;
//         CUCar: Codeunit "CARAUthentication CU";
//         CUJSONFILe: Codeunit 52011;

// }
