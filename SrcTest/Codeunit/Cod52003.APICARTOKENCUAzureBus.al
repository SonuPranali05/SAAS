namespace SAAS.SAAS;

codeunit 52003 API_CAR_TOKEN_CU
{


    procedure getaccesstokenfromazurebus(var ClientID: Text; var ClientSecret: Text; var Scope: Text; var GrantType: Text; TokenURL: Text): Text
    //Client.Get('https://api.businesscentral.dynamics.com/v2.0/95e6f993-c03c-4be8-9ff5-99fb427cc3c8/UAT_Prod/ODataV4/Company(CRONUSUSACInc.)/CarApi', Response);
    var
        Client: HttpClient;
        Header: HttpHeaders;
        Content: HttpContent;
        Response: HttpResponseMessage;
        ResponseText: Text;
        JSONText: Text;
        RecCarIntSetup: Record "CAR INTEGRATION SETUP";
        URL: Text;
    begin
        RecCarIntSetup.FindFirst();
        ClientID := RecCarIntSetup."Client ID";
        ClientSecret := RecCarIntSetup."Client Secret Key";
        GrantType := RecCarIntSetup."Grant Type";
        Scope := RecCarIntSetup.Scope;
        TokenURL := RecCarIntSetup."Token Generation URL";
        Clear(JSONText);
        Clear(ResponseText);
        Content.Clear();
        Header.Clear();
        Client.Clear();
        URL := TokenURL;
        JSONText := 'client_id:' + ClientID + '&' + 'scope=' + Scope + '&' + 'client_secret=' + ClientSecret + '&' + 'grant_type=' + GrantType;
        Content.WriteFrom(JSONText);
        Content.GetHeaders(Header);
        Header.Remove('Content-Type');
        Header.Remove('Charset');
        Header.Add('Content-Type', 'application/x-www-form-urlencoded');
        If Client.Post(URL, Content, Response) then
            if Response.IsSuccessStatusCode then begin
                Response.Content.ReadAs(ResponseText);
                //AccessToken := Getaccesstoken(ResponseText)
                exit(Getaccesstoken(ResponseText));
            end else begin
                Response.Content.ReadAs(ResponseText);
                Message('Error Resp : %1', ResponseText)
            end;

    end;

    procedure Getaccesstoken(var Data: Text): Text

    var
        JSONObj: JsonObject;
        JSONVal: JsonValue;
        JSONTok: JsonToken;
        Data1: Text;
    begin
        Clear(JSONObj);
        Clear(JSONTok);
        Clear(JSONVal);
        Clear(Data1);
        Data1 := Data;
        JSONObj.ReadFrom(Data1);
        If JSONObj.Get('access token', JSONTok) then
            if JSONTok.IsValue then
                JSONVal := JSONTok.AsValue();
        if not JSONVal.IsNull and not JSONVal.IsUndefined then exit(JSONTok.AsValue().AsText())


    end;


}
