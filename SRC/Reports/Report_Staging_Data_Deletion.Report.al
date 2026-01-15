report 50009 Report_Staging_Data_Deletion
{
    Caption = 'Staging Data Deletion Report';
    ProcessingOnly = true;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Permissions = tabledata "Sales Invoiec Header Staging"=RIDM,
        tabledata "Sales Invoiec Line Staging"=RIDM;

    dataset
    {
        dataitem(SalesInvoiecHeaderStaging; "Sales Invoiec Header Staging")
        {
            //RequestFilterFields = "Transaction Date";
            trigger OnPreDataItem()
            begin
                // SetFilter(SalesInvoiecHeaderStaging."Transaction Date", '<>%1', 0D);
                SetFilter(SalesInvoiecHeaderStaging."Transaction Date", DateFilter);
                SetFilter(SalesInvoiecHeaderStaging."Process Date time", '%1', 0DT);
            // //GIL
            /*
                  RecStagingSalesHeader.Reset();
                  RecStagingSalesHeader.SetFilter(RecStagingSalesHeader."Transaction Date", DateFilter);
                  RecStagingSalesHeader.SetFilter(RecStagingSalesHeader."Process Date time", '%1', 0DT);
                  If RecStagingSalesHeader.FindSet() then
                      repeat
                          Count3 := Count3 + 1;
                          RecStagingSalesLine.SetRange(RecStagingSalesLine."Sales Invoice No.", RecStagingSalesHeader."Sales Invoice No.");
                          If RecStagingSalesLine.FindSet() then
                              repeat
                                  Count4 := Count4 + 1;
                              until RecStagingSalesLine.Next() = 0;

                      until RecStagingSalesHeader.Next() = 0;

                  If Confirm('Do you want to proceed with Data Deletion of Header Count %1 and Line Count %2', true, Count3, Count4) then
                      Proceed := true
                  else
                      Message('Cancelled');
                      */
            end;
            trigger OnAfterGetRecord()
            begin
                //If Proceed then begin
                Count2:=Count2 + 1;
                RecSalesInvLineStag.Reset();
                RecSalesInvLineStag.SetRange(RecSalesInvLineStag."Sales Invoice No.", SalesInvoiecHeaderStaging."Sales Invoice No.");
                If RecSalesInvLineStag.FindSet()then repeat Count1:=Count1 + 1;
                        RecSalesInvLineStag.Delete();
                    Until RecSalesInvLineStag.Next() = 0;
                SalesInvoiecHeaderStaging.Delete();
            //end;
            end;
            trigger OnPostDataItem()
            begin
                Message('Records Deleted in Sales Line %1', Count1);
                Message('Record Deleted in Sales Header %1', Count2);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field(DateFilter; DateFilter)
                    {
                        Caption = 'Select Date';
                        ApplicationArea = All;
                        ShowMandatory = true;
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    trigger OnPreReport()
    begin
        Clear(Count1);
        Clear(Count2);
        Clear(Count3);
        Clear(Count4);
        RecUserSetup.SetRange(RecUserSetup."User ID", UserId); //Changed from DBUserid to user id_PG_30122024
        If RecUserSetup.FindFirst()then If not RecUserSetup."Allow Staging Modification" then Error('You do not have permission to run this Report ');
        if DateFilter = '' then Error('Please enter the date');
    end;
    var RecSalesInvLineStag: Record "Sales Invoiec Line Staging";
    SDate: Date;
    Count1: Integer;
    Count2: Integer;
    DateFilter: Text;
    RecUserSetup: Record "User Setup";
    RecStagingSalesHeader: Record "Sales Invoiec Header Staging";
    RecStagingSalesLine: Record "Sales Invoiec Line Staging";
    Count3: Integer;
    Count4: Integer;
    Proceed: Boolean;
}
