// namespace SAAS.SAAS;

// codeunit 50001 "CARAUthentication CU"
// {
//     trigger OnRun()
//     var
//         CU: Codeunit "API_CAR_TOKEN_CU";
//         CU2: Codeunit 52004;
//         CU3: Codeunit 52005;
//         RecCarIntSetup: Record "CAR INTEGRATION SETUP";
//         AccessToken: Text;
//     begin
//         RecCarIntSetup.Get('POST');
//         // AccessToken := CU.getaccesstokenfromazurebus(RecCarIntSetup."Client ID", RecCarIntSetup.Scope, RecCarIntSetup."Client Secret Key", RecCarIntSetup."Grant Type", RecCarIntSetup."Token Generation URL");
//         //AccessToken := CU2.CallBusinessCentralAPIusingMS(TenantId, RecCarIntSetup."Client ID", RecCarIntSetup."Client Secret Key", RecCarIntSetup.Scope);
//         AccessToken := CU3.CallBusinessCentralAPIusingHTTP(TenantId, RecCarIntSetup."Client ID", RecCarIntSetup."Client Secret Key", RecCarIntSetup.Scope, RecCarIntSetup."Token Generation URL");
//         Message('Response is :%1', AccessToken);
//     end;

//     var

//         JSONObject1: JsonObject;
//         JSONObject2: JsonObject;
//         JSONValue1: JsonValue;
//         JSONToken1: JsonToken;

// }
