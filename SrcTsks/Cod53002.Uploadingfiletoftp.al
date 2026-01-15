codeunit 53002 "Uploading file to ftp"
{
    procedure UploadFileToFTPViaAPI()
    var
        FileName: Text;
        InStream: InStream;
        TempBlob: Codeunit "Temp Blob";
        HttpClient: HttpClient;
        HttpRequest: HttpRequestMessage;
        HttpResponse: HttpResponseMessage;
        HttpContent: HttpContent;
        UploadURL: Text;
        HTTPHeader: HttpHeaders;
    begin
        //FileName := 'G_finalApplication.pdf';
        if UploadIntoStream('Select File to Upload', '', '', FileName, InStream) then begin
            TempBlob.CreateInStream(InStream);
            // HttpContent.WriteFrom(TempBlob);
            HttpContent.WriteFrom(InStream);
            HttpContent.GetHeaders(HTTPHeader);
            HTTPHeader.Remove('Content-Type');
            HTTPHeader.Add('Content-Type', 'application/octet-stream');
            HttpRequest.Method := 'POST';
            UploadURL := 'https://your-function-url/api/UploadToFTP?filename=' + FileName;
            // HttpRequest.RequestUri := UploadURL;
            HttpRequest.Content := HttpContent;

            if HttpClient.Send(HttpRequest, HttpResponse) then
                Message('Upload completed. Status: %1', HttpResponse.HttpStatusCode)
            else
                Error('Failed to upload file to FTP via API.');
        end else
            Message('No file selected.');
    end;

}
