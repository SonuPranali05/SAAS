page 50002 New_Role_Center
//GITL_RT_22112024++
{
    // CurrPage."Help And Setup List".ShowFeatured;
    Caption = 'User Role Manager';
    PageType = RoleCenter;

    // ApplicationArea = all;
    // UsageCategory = Administration;
    layout
    {
        area(rolecenter)
        {
        // part(Control139; "Headline RC Business Manager")
        // {
        //     ApplicationArea = Basic, Suite;
        // }
        // part(Control16; "O365 Activities")
        // {
        //     AccessByPermission = TableData "Activities Cue" = I;
        //     ApplicationArea = Basic, Suite;
        // }
        // part("User Tasks Activities"; "User Tasks Activities")
        // {
        //     ApplicationArea = Suite;
        // }
        // part("Emails"; "Email Activities")
        // {
        //     ApplicationArea = Basic, Suite;
        // }
        // part(ApprovalsActivities; "Approvals Activities")
        // {
        //     ApplicationArea = Suite;
        // }
        // part("Intercompany Activities"; "Intercompany Activities")
        // {
        //     ApplicationArea = Intercompany;
        // }
        // part(Control46; "Team Member Activities No Msgs")
        // {
        //     ApplicationArea = Suite;
        // }
        // part(Control55; "Help And Chart Wrapper")
        // {
        //     ApplicationArea = Basic, Suite;
        //     Caption = '';
        // }
        // part("Favorite Accounts"; "My Accounts")
        // {
        //     ApplicationArea = Basic, Suite;
        //     Caption = 'Favorite Accounts';
        // }
        // part(Control9; "Trial Balance")
        // {
        //     AccessByPermission = TableData "G/L Entry" = R;
        //     ApplicationArea = Basic, Suite;
        // }
        // part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
        // {
        //     AccessByPermission = TableData "Power BI Context Settings" = I;
        //     ApplicationArea = Basic, Suite;
        // }
        // part("My Job Queue"; "My Job Queue")
        // {
        //     ApplicationArea = Basic, Suite;
        //     Visible = false;
        // }
        // part(Control96; "Report Inbox Part")
        // {
        //     AccessByPermission = TableData "Report Inbox" = IMD;
        //     ApplicationArea = Suite;
        // }
        // part(PowerBIEmbeddedReportPart2; "Power BI Embedded Report Part")
        // {
        //     AccessByPermission = TableData "Power BI Context Settings" = I;
        //     ApplicationArea = Basic, Suite;
        //     SubPageView = where(Context = const('Power BI Part II'));
        //     Visible = false;
        // }
        // part(PowerBIEmbeddedReportPart3; "Power BI Embedded Report Part")
        // {
        //     AccessByPermission = TableData "Power BI Context Settings" = I;
        //     ApplicationArea = Basic, Suite;
        //     SubPageView = where(Context = const('Power BI Part III'));
        //     Visible = false;
        // }
        // systempart(MyNotes; MyNotes)
        // {
        //     ApplicationArea = Basic, Suite;
        // }
        }
    }
    actions
    {
        // area(creation)
        // {
        //     action("Sales Quote")
        //     {
        //         AccessByPermission = TableData "Sales Header" = IMD;
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Sales Quote';
        //         Image = NewSalesQuote;
        //         RunObject = Page "Sales Quote";
        //         RunPageMode = Create;
        //         ToolTip = 'Offer items or services to a customer.';
        //     }
        //     action("Sales Order")
        //     {
        //         AccessByPermission = TableData "Sales Header" = IMD;
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Sales Order';
        //         Image = NewOrder;
        //         RunObject = Page "Sales Order";
        //         RunPageMode = Create;
        //         ToolTip = 'Create a new sales order for items or services.';
        //     }
        //     action("Sales Invoice")
        //     {
        //         AccessByPermission = TableData "Sales Header" = IMD;
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Sales Invoice';
        //         Image = NewSalesInvoice;
        //         RunObject = Page "Sales Invoice";
        //         RunPageMode = Create;
        //         ToolTip = 'Create a new invoice for the sales of items or services. Invoice quantities cannot be posted partially.';
        //     }
        //     action("Purchase Quote")
        //     {
        //         AccessByPermission = TableData "Purchase Header" = IMD;
        //         ApplicationArea = Suite;
        //         Caption = 'Purchase Quote';
        //         Image = NewSalesQuote;
        //         RunObject = Page "Purchase Quote";
        //         RunPageMode = Create;
        //         ToolTip = 'Create a new purchase quote.';
        //     }
        //     action("<Page Purchase Order>")
        //     {
        //         AccessByPermission = TableData "Purchase Header" = IMD;
        //         ApplicationArea = Suite;
        //         Caption = 'Purchase Order';
        //         Image = NewOrder;
        //         RunObject = Page "Purchase Order";
        //         RunPageMode = Create;
        //         ToolTip = 'Create a new purchase order.';
        //     }
        //     action("Purchase Invoice")
        //     {
        //         AccessByPermission = TableData "Purchase Header" = IMD;
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Purchase Invoice';
        //         Image = NewPurchaseInvoice;
        //         RunObject = Page "Purchase Invoice";
        //         RunPageMode = Create;
        //         ToolTip = 'Create a purchase invoice to mirror a sales document sent by a vendor.';
        //     }
        // }
        // area(processing)
        // {
        //     action("Navigate")
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Find entries...';
        //         Image = Navigate;
        //         RunObject = Page Navigate;
        //         ShortCutKey = 'Ctrl+Alt+Q';
        //         ToolTip = 'Find entries and documents that exist for the document number and posting date on the selected document. (Formerly this action was named Navigate.)';
        //     }
        //     group(New)
        //     {
        //         Caption = 'New';
        //         Image = New;
        //         action(Customer)
        //         {
        //             AccessByPermission = TableData Customer = IMD;
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Customer';
        //             Image = Customer;
        //             RunObject = Page "Customer Card";
        //             RunPageMode = Create;
        //             ToolTip = 'Register a new customer.';
        //         }
        //         action(Vendor)
        //         {
        //             AccessByPermission = TableData Vendor = IMD;
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Vendor';
        //             Image = Vendor;
        //             RunObject = Page "Vendor Card";
        //             RunPageMode = Create;
        //             ToolTip = 'Register a new vendor.';
        //         }
        //     }
        //     group(Payments)
        //     {
        //         Caption = 'Payments';
        //         action("Payment Reconciliation Journals")
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Reconcile Imported Payments';
        //             Image = ApplyEntries;
        //             RunObject = Codeunit "Pmt. Rec. Journals Launcher";
        //             ToolTip = 'Reconcile your bank account by importing transactions and applying them, automatically or manually, to open customer ledger entries, open vendor ledger entries, or open bank account ledger entries.';
        //         }
        //         action("Import Bank Transactions")
        //         {
        //             AccessByPermission = TableData "Bank Export/Import Setup" = IMD;
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Import Bank Transactions...';
        //             Image = Import;
        //             RunObject = Codeunit "Pmt. Rec. Jnl. Import Trans.";
        //             ToolTip = 'To start the process of reconciling new payments, import a bank feed or electronic file containing the related bank transactions.';
        //         }
        //         action("Register Customer Payments")
        //         {
        //             AccessByPermission = TableData "Payment Registration Setup" = IMD;
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Register Customer Payments';
        //             Image = Payment;
        //             RunObject = Page "Payment Registration";
        //             ToolTip = 'Process your customer payments by matching amounts received on your bank account with the related unpaid sales invoices, and then post the payments.';
        //         }
        //         action("Create Vendor Payments")
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Create Vendor Payments';
        //             Image = SuggestVendorPayments;
        //             RunObject = Page "Vendor Ledger Entries";
        //             RunPageView = where("Document Type" = filter(Invoice),
        //                                 "Remaining Amount" = filter(< 0),
        //                                 "Applies-to ID" = filter(''));
        //             ToolTip = 'Opens vendor ledger entries for all vendors with invoices that have not been paid yet.';
        //         }
        //     }
        //     group(Reports)
        //     {
        //         Caption = 'Reports';
        //         group("Financial Statements")
        //         {
        //             Caption = 'Financial Statements';
        //             Image = ReferenceData;
        //             action("Balance Sheet")
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Balance Sheet';
        //                 Image = "Report";
        //                 RunObject = Report "Balance Sheet";
        //                 ToolTip = 'View your company''s assets, liabilities, and equity.';
        //             }
        //             action("Income Statement")
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Income Statement';
        //                 Image = "Report";
        //                 RunObject = Report "Income Statement";
        //                 ToolTip = 'View your company''s income and expenses.';
        //             }
        //             action("Statement of Cash Flows")
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Statement of Cash Flows';
        //                 Image = "Report";
        //                 RunObject = Report "Statement of Cashflows";
        //                 ToolTip = 'View a financial statement that shows how changes in balance sheet accounts and income affect the company''s cash holdings, displayed for operating, investing, and financing activities respectively.';
        //             }
        //             action("Statement of Retained Earnings")
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Statement of Retained Earnings';
        //                 Image = "Report";
        //                 RunObject = Report "Retained Earnings Statement";
        //                 ToolTip = 'View a report that shows your company''s changes in retained earnings for a specified period by reconciling the beginning and ending retained earnings for the period, using information such as net income from the other financial statements.';
        //             }
        //             action("Sales Taxes Collected")
        //             {
        //                 ApplicationArea = SalesTax;
        //                 Caption = 'Sales Taxes Collected';
        //                 Image = "Report";
        //                 RunObject = Report "Sales Taxes Collected";
        //                 ToolTip = 'View a report that shows the sales taxes that have been collected on behalf of the authorities.';
        //             }
        //         }
        //     }
        // }
        // area(reporting)
        // {
        // group("Excel Reports")
        // {
        //     Caption = 'Excel Reports';
        //     Image = Excel;
        //     action(ExcelTemplatesBalanceSheet)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Balance Sheet';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template Balance Sheet";
        //         ToolTip = 'Open a spreadsheet that shows your company''s assets, liabilities, and equity.';
        //     }
        //     action(ExcelTemplateIncomeStmt)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Income Statement';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template Income Stmt.";
        //         ToolTip = 'Open a spreadsheet that shows your company''s income and expenses.';
        //     }
        //     action(ExcelTemplateCashFlowStmt)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Cash Flow Statement';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template CashFlow Stmt.";
        //         ToolTip = 'Open a spreadsheet that shows how changes in balance sheet accounts and income affect the company''s cash holdings.';
        //     }
        //     action(ExcelTemplateRetainedEarn)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Retained Earnings Statement';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template Retained Earn.";
        //         ToolTip = 'Open a spreadsheet that shows your company''s changes in retained earnings based on net income from the other financial statements.';
        //     }
        //     action(ExcelTemplateTrialBalance)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Trial Balance';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template Trial Balance";
        //         ToolTip = 'Open a spreadsheet that shows a summary trial balance by account.';
        //     }
        //     action(ExcelTemplateAgedAccPay)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Aged Accounts Payable';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template Aged Acc. Pay.";
        //         ToolTip = 'Open a spreadsheet that shows a list of aged remaining balances for each vendor by period.';
        //     }
        //     action(ExcelTemplateAgedAccRec)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Aged Accounts Receivable';
        //         Image = "Report";
        //         RunObject = Codeunit "Run Template Aged Acc. Rec.";
        //         ToolTip = 'Open a spreadsheet that shows when customer payments are due or overdue by period.';
        //     }
        // }
        // area(embedding)
        // {
        //     ToolTip = 'Manage your business. See KPIs, trial balance, and favorite customers.';
        //     action(Customers)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Customers';
        //         RunObject = Page "Customer List";
        //         ToolTip = 'View or edit detailed information for the customers that you trade with. From each customer card, you can open related information, such as sales statistics and ongoing orders, and you can define special prices and line discounts that you grant if certain conditions are met.';
        //     }
        //     action(Vendors)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Vendors';
        //         RunObject = Page "Vendor List";
        //         ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
        //     }
        //     action(Items)
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Items';
        //         RunObject = Page "Item List";
        //         ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
        //     }
        //     action("Bank Accounts")
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Bank Accounts';
        //         Image = BankAccount;
        //         RunObject = Page "Bank Account List";
        //         ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
        //     }
        //     action("Chart of Accounts")
        //     {
        //         ApplicationArea = Basic, Suite;
        //         Caption = 'Chart of Accounts';
        //         RunObject = Page "Chart of Accounts";
        //         ToolTip = 'View or organize the general ledger accounts that store your financial data. All values from business transactions or internal adjustments end up in designated G/L accounts. Business Central includes a standard chart of accounts that is ready to support businesses in your country, but you can change the default accounts and add new ones.';
        //     }
        // }
        area(Processing)
        {
            group("Sales Invoice Stagingg List")
            {
                Caption = 'Sales Invoice Staging List';
                Image = List;

                action(SalesStagingList)
                {
                    ApplicationArea = Suite;
                    Caption = 'Sales Invoice Staging List';
                    RunObject = Page "Sales Invoice Staging List";
                    Scope = Page;
                // RunPageView = where("Template Type" = const(General),
                //                     Recurring = const(false));
                //ToolTip = 'Post financial transactions directly to general ledger accounts and other accounts, such as bank, customer, vendor, and employee accounts. Posting with a general journal always creates entries on general ledger accounts. This is true even when, for example, you post a journal line to a customer account, because an entry is posted to a general ledger receivables account through a posting group.';
                }
            }
            group(PSalesInvoice)
            {
                Caption = 'Posted Sales Invoice';

                //ToolTip = 'Process incoming and outgoing payments. Set up bank accounts and service connections for electronic banking.';
                action("Posted Saless Invoice")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoice';
                    RunObject = Page "Posted Sales Invoices";
                    Scope = Page;
                //ToolTip = 'Combine various financial data sources to find out when a cash surplus or deficit might happen or whether you should pay down debt, or borrow to meet upcoming expenses.';
                }
            }
        }
        area(sections)
        {
            group(PostedSalesInvoice)
            {
                Caption = 'Posted Sales Invoice';

                //ToolTip = 'Process incoming and outgoing payments. Set up bank accounts and service connections for electronic banking.';
                action("Posted Sales Invoice")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoice';
                    RunObject = Page "Posted Sales Invoices";
                //ToolTip = 'Combine various financial data sources to find out when a cash surplus or deficit might happen or whether you should pay down debt, or borrow to meet upcoming expenses.';
                }
            }
            group("Sales Invoice Staging List")
            {
                Caption = 'Sales Invoice Staging List';
                Image = List;

                action(SalesInvoiceStagingList)
                {
                    ApplicationArea = Suite;
                    Caption = 'Sales Invoice Staging List';
                    RunObject = Page "Sales Invoice Staging List";
                // RunPageView = where("Template Type" = const(General),
                //                     Recurring = const(false));
                //ToolTip = 'Post financial transactions directly to general ledger accounts and other accounts, such as bank, customer, vendor, and employee accounts. Posting with a general journal always creates entries on general ledger accounts. This is true even when, for example, you post a journal line to a customer account, because an entry is posted to a general ledger receivables account through a posting group.';
                }
            }
        }
    }
}
