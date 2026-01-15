// namespace SAAS.SAAS;
// using System.Security.Authentication;

// codeunit 52004 APICARTokenAuth_MS
// {
//     procedure CallBusinessCentralAPIusingMS(TenantId: text; ClientID: Text; ClientSecret: text; Scope: Text) Result: Text
//     var

//     begin
//         RecCARIntSetup.FindFirst();
//         URL := RecCARIntSetup."Token Generation URL";
//         //GrantType := RecCARIntSetup."Grant Type";
//         TenantID := '95e6f993-c03c-4be8-9ff5-99fb427cc3c8';
//         GetAccessToken(TenantId, ClientID, ClientSecret, URL);

//         exit(CheckResult);
//         //Message('Result is %1', CheckResult());
//     end;

//     local procedure GetAccessToken(TenantID: Text; ClientID: Text; ClientSecret: text; OAuthURL: Text)
//     var
//         OAuth2: Codeunit OAuth2;
//         Scope: Text;
//     begin
//         Scope := RecCARIntSetup.Scope;
//         if not OAuth2.AcquireTokenWithClientCredentials(ClientID, ClientSecret, OAuthURL, '', Scope, AccToken) then
//             Error('Failed to retrieve access Token \%1', GetLastErrorText());

//     end;

//     local procedure CheckResult() Result: Text
//     var
//         Client: HttpClient;
//         Response: HttpResponseMessage;

//     begin
//         URLMain := '';
//         Client.DefaultRequestHeaders.Add('Authorization', 'Bearer ' + AccToken);
//         if not Client.Get('https://api.businesscentral.dynamics.com/v2.0/95e6f993-c03c-4be8-9ff5-99fb427cc3c8/UAT_Prod/ODataV4/Company', Response) then
//             if Response.IsBlockedByEnvironment then
//                 Error('Response block by envoirnment')
//             else
//                 Error('Request to Bc failed %1', GetLastErrorText());
//         if not Response.IsSuccessStatusCode then
//             Error('Request to BC failed %1, %2', Response.HttpStatusCode, Response.ReasonPhrase)
//         else
//             Response.Content.ReadAs(Result);



//     end;

//     var
//         TenantID: Text;
//         URL: Text;
//         AccToken: Text;
//         URLMain: Text;
//         RecCARIntSetup: Record "CAR INTEGRATION SETUP";
//     // Result: Text;
// }
