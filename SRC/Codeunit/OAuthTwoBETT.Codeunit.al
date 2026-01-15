// codeunit 61553 OAuthTwoBETT
// {
//     procedure GetAccessTokenUsingHttp(var AccessToken: Text; ClientID: Text; Scope: Text; ClientSecret: Text; GrantType: Text; Resource: Text; OAuthTokenURL: Text)
//     var
//         VJsonObjectHeader: JsonObject;
//         VJsonArray: JsonArray;
//         ContentHeaders: HttpHeaders;
//         Content: HttpContent;
//         Client: HttpClient;
//         Response: HttpResponseMessage;
//         ResponseTxt: Text;
//         VJsonText: Text;
//         url: Text;
//     begin
//         VJsonText := 'client_id=' + ClientID + '&' + 'scope=' + Scope + '&' + 'client_secret=' + ClientSecret + '&' + 'grant_type=' + GrantType + '&' + 'resource=' + Resource;
//         url := OAuthTokenURL;
//         Content.WriteFrom(VJsonText);
//         ContentHeaders.Clear();
//         Content.GetHeaders(ContentHeaders);
//         ContentHeaders.Remove('Content-Type');
//         ContentHeaders.Remove('Charset');
//         ContentHeaders.Add('Content-Type', 'application/x-www-form-urlencoded');
//         if Client.Post(url, Content, Response) then
//             if Response.IsSuccessStatusCode() then begin
//                 Response.Content().ReadAs(ResponseTxt);
//                 AccessToken := ReadTokenFromJSON(ResponseTxt);
//             end
//             else begin
//                 Response.Content().ReadAs(ResponseTxt);
//             end;
//     end;
//     //MD-4473-GITLSS-
//     procedure GetAccessTokenAzureBus(var AccessToken: Text; ClientID: Text; Scope: Text; ClientSecret: Text; GrantType: Text; Resource: Text; OAuthTokenURL: Text)
//     var
//         VJsonObjectHeader: JsonObject;
//         VJsonArray: JsonArray;
//         ContentHeaders: HttpHeaders;
//         Content: HttpContent;
//         Client: HttpClient;
//         Response: HttpResponseMessage;
//         ResponseTxt: Text;
//         VJsonText: Text;
//         url: Text;
//     begin
//         VJsonText := 'client_id=' + ClientID + '&' + 'scope=' + Scope + '&' + 'client_secret=' + ClientSecret + '&' + 'grant_type=' + GrantType;
//         url := OAuthTokenURL;
//         Content.WriteFrom(VJsonText);
//         ContentHeaders.Clear();
//         Content.GetHeaders(ContentHeaders);
//         ContentHeaders.Remove('Content-Type');
//         ContentHeaders.Remove('Charset');
//         ContentHeaders.Add('Content-Type', 'application/x-www-form-urlencoded');
//         if Client.Post(url, Content, Response) then
//             if Response.IsSuccessStatusCode() then begin
//                 Response.Content().ReadAs(ResponseTxt);
//                 AccessToken := ReadTokenFromJSON(ResponseTxt);
//             end
//             else begin
//                 Response.Content().ReadAs(ResponseTxt);
//             end;
//     end;
//     //MD-4473-GITLSS+
//     procedure ReadTokenFromJSON(Data: Text): Text
//     var
//         JToken: JsonToken;
//         JToken2: JsonToken;
//         JToken3: JsonToken;
//         JToken4: JsonToken;
//         JToken5: JsonToken;
//         JObject2: JsonObject;
//         JObject3: JsonObject;
//         Nested1: Text;
//         Nested2: Text;
//         JValue: JsonValue;
//         JObject: JsonObject;
//     begin
//         if Data = '' then exit;
//         Clear(JToken);
//         Clear(JToken2);
//         Clear(JToken3);
//         Clear(JToken4);
//         Clear(JToken5);
//         Clear(JObject2);
//         Clear(JObject3);
//         Nested1 := Data;
//         JObject3.ReadFrom(Nested1);
//         Clear(JToken5);
//         if JObject3.Get('access_token', JToken5) then
//             if JToken5.IsValue then begin
//                 JValue := JToken5.AsValue();
//                 if not JValue.IsNull and not JValue.IsUndefined then exit(JToken5.AsValue().AsText());
//             end;
//     end;

//     local procedure ClientCredentialsV2(): Text
//     var
//         Scopes: List of [Text];
//         AuthorityUrl: Text;
//         url: Text;
//         OAuth2: Codeunit OAuth2;
//         GrantType: Option ClientCredsV2,AuthCodeV2,OBOV2,AuthCodeCacheV2,OBOTokTokCachV2,OBONewTokTokCachV2;
//         Client_Id: Text;
//         ClientSecret: Text;
//         MicrosoftOAuth2Url: Text;
//         OAuthAdminConsentUrl: Text;
//         ResourceURL: Label 'https://api.businesscentral.dynamics.com/';
//         AadTenantId: Text;
//         ErrorMessage: Text;
//         RedirectURL: Text;
//         AccessToken: Text;
//     begin
//         OAuth2.GetDefaultRedirectURL(RedirectURL);
//         Client_Id := '95bdb3f4-2881-4227-8dce-42d6e1560c68';
//         ClientSecret := 'U~q935sTYVZWT~g9dHokdYx5Md_pCuy~HA';
//         AadTenantId := 'b952e299-91f0-49ac-9152-a1b0e59ac5a2';
//         MicrosoftOAuth2Url := 'https://login.microsoftonline.com/' + AadTenantId + '/oauth2/v2.0/token'; //TOKEN
//         MicrosoftOAuth2Url := 'https://login.microsoftonline.com/organizations/oauth2/v2.0/token'; //TOKEN
//         OAuthAdminConsentUrl := 'https://login.microsoftonline.com/common/adminconsent';
//         Scopes.Add(ResourceURL + '.default');
//         AuthorityUrl := 'https://login.microsoftonline.com/b952e299-91f0-49ac-9152-a1b0e59ac5a2/oauth2/v2.0/authorize';
//         OAuth2.AcquireTokenWithClientCredentials(Client_Id, ClientSecret, AuthorityUrl, RedirectURL, ResourceURL, AccessToken);
//         exit(AccessToken)
//     end;
//     //sample use of Bearer Token
//     local procedure GETRequestUsingOAuth(URL: Text; AccessToken: Text)
//     var
//         RequestMessage: HttpRequestMessage;
//         VJsonObjectHeader: JsonObject;
//         VJsonArray: JsonArray;
//         RequestHeaders: HttpHeaders;
//         Content: HttpContent;
//         Client: HttpClient;
//         Response: HttpResponseMessage;
//         ResponseTxt: Text;
//         VJsonText: Text;
//     begin
//         Client.DefaultRequestHeaders.TryAddWithoutValidation('Authorization', 'Bearer ' + AccessToken);
//         if Client.Get(URL, Response) then
//             if Response.IsSuccessStatusCode() then begin
//                 Response.Content().ReadAs(ResponseTxt);
//                 Message(ResponseTxt);
//             end
//             else begin
//                 Response.Content().ReadAs(ResponseTxt);
//                 Message(ResponseTxt);
//             end;
//     end;
// }
