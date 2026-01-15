namespace SAAS.SAAS;
using Microsoft.Finance.Currency;
using Microsoft.Finance.GeneralLedger.Setup;

codeunit 52002 APICodeunitTest
{
    procedure GetExchangeRate(Currency: Record Currency)
    var
        HttpClient: HttpClient;
        HttpResponse: HttpResponseMessage;
        ResponseText: Text;
        HttpRequest: HttpRequestMessage;
        url: Text;
        RecGeneralLedSetup: Record "General Ledger Setup";
    begin
        RecGeneralLedSetup.FindFirst();

        Url := StrSubstNo('http://data.fixer.io/api/latest?base=%1&symbol=%2', RecGeneralLedSetup.GetCurrencyCode(''), Currency.Code);
        If HttpClient.Get(url, HttpResponse) then begin
            HttpResponse.Content.ReadAs(ResponseText);
            Message(ResponseText);

        end;
    end;
}
