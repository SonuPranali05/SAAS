codeunit 52001 APICodeunit
{
    procedure RUNAPI()
    var
        Client: HttpClient;
        Header: HttpHeaders;
        Request: HttpRequestMessage;
        Content: HttpContent;
        Response: HttpResponseMessage;
        Result: Text;
    begin





        // Request.SetRequestUri('https://jsonplaceholder.typicode.com/posts');
        Client.Get('https://jsonplaceholder.typicode.com/posts', Response);

        //Request.Method('GET');

        //If Client.Send(Request, Response) then
        If Response.IsSuccessStatusCode then begin
            Response.Content.ReadAs(Result);
            Message('%1', Result);
        end else
            Error('Fail');

        // Client.GetBaseAddress


    end;

}
