namespace SAAS.SAAS;

codeunit 52005 APICARTOKEN_HTTTP
{
    procedure CallBusinessCentralAPIusingHTTP(TenantID: Text; ClientID: Text; ClientSecret: Text;
     Scope: text; URL: Text) Result: Text
    var
    begin
        GetTokenUsingHTTP(TenantID, ClientID, ClientSecret, Scope, URL);
        exit(CheckResult());
    end;

    local procedure GetTokenUsingHTTP(TenantID: Text; ClientID: Text; ClientSecret: Text;
     Scope: text; URL: Text)
    var
        Content: HttpContent;
        Header: HttpHeaders;
        Response: HttpResponseMessage;
        Client: HttpClient;
        ResponseMessage: Text;
        JSONObj: JsonObject;
        JSONVal: JsonValue;
        JSONTok: JsonToken;
        JSONText: Text;

    begin
        TenantID := '95e6f993-c03c-4be8-9ff5-99fb427cc3c8';
        JSONText := StrSubstNo('access_token_url=%1&client_id=%2&client_secret=%3&grant_type=%4&scope=%5', TenantID, ClientID, ClientSecret, 'client_credentials', Scope);
        Content.WriteFrom(JSONText);
        Header.Clear();
        Content.GetHeaders(Header);
        Header.Remove('Content-Type');
        //Header.Remove('Charset');
        Header.Add('Content-Type', 'application/x-www-form-urlencoded');
        if Client.Post(URL, Content, Response) then
            if Response.IsSuccessStatusCode then begin
                Response.Content.ReadAs(ResponseMessage);
                // JSONTok.ReadFrom(ResponseMessage);
                // JSONObj := JSONTok.AsObject();
                // AccessToken := GetJSONTok(JSONObj, 'access_token').AsValue().AsText();
                JSONObj.ReadFrom(ResponseMessage);
                If JSONObj.Get('access_token', JSONTok) then
                    if JSONTok.IsValue then
                        JSONVal := JSONTok.AsValue();
                if not JSONVal.IsNull and not JSONVal.IsUndefined then
                    AccessToken := (JSONTok.AsValue().AsText())

            end else
                Error(Format(Response.Content));

    end;

    // procedure GetJSONTok(JSONObj: JsonObject; Tokenkey: Text) JSONToken: JsonToken
    // begin
    //     if not JSONObj.Get(Tokenkey, JSONToken) then Error('Could not find the key with Token Key %1', Tokenkey);
    // end;

    local procedure CheckResult() Result: Text
    var
        Client: HttpClient;
        Response: HttpResponseMessage;

    begin
        // URLMain := '';
        Client.Clear();
        Client.DefaultRequestHeaders.Add('Authorization', 'Bearer ' + AccessToken);
        if not Client.Get('https://api.businesscentral.dynamics.com/v2.0/95e6f993-c03c-4be8-9ff5-99fb427cc3c8/UAT_Prod/api/sd/custom/v2.0/companies(41c27dfb-c2e6-ef11-9347-6045bdac9408)/cars', Response) then
            if Response.IsBlockedByEnvironment then
                Error('Response block by envoirnment')
            else
                Error('Request to Bc failed %1', GetLastErrorText());
        if not Response.IsSuccessStatusCode then
            Error('Request to BC failed %1, %2', Response.HttpStatusCode, Response.ReasonPhrase)
        else
            Response.Content.ReadAs(Result);
    end;

    var
        AccessToken: Text;
}
