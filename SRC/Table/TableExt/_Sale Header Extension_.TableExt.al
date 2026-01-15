tableextension 50014 "Sale Header Extension" extends "Sales Header"
{
    fields
    {
        field(50000; "MAWB (Master Airway Bill)"; code[20])
        {
        }
        field(50001; "Payment Reference No."; code[250]) //Changed from 50 to 250 //PG_02012025
        {
        }
        field(50002; "Payment Mode"; code[20])
        {
        }
        field(50003; "Cashier Code"; Code[20])
        {
        }
        field(50004; "Customer VAT No."; Code[20])
        {
        }
        field(50005; "Invoice No. (Cosys)"; Code[20])
        {
        }
        field(50006; "Customer Contact No."; Code[20])
        {
        //NotBlank = true;
        }
        field(50007; "Cash Customer"; Boolean)
        {
        }
        //GITL_PG_09122024++
        field(50008; "Total Pieces"; Integer)
        {
        }
        field(50009; "Consignee Name"; Text[256])
        {
        }
        field(50010; "Agent Name"; Text[256])
        {
        }
        field(50011; "Delivered Pieces"; Integer)
        {
        }
        field(50013; "Customs Doc Ref Number"; Integer)
        {
        }
        //GITL_PG_25122024++
        // field(50013; "Tax Invoice"; Boolean)
        // { }
        //GITL_PG_25122024--
        //GITL_PG_09122024--
        // field(50008; "SADAD Payment Referance No."; code[50])
        // {
        // }
        field(50012; "Customer Name"; Text[100])
        {
        }
    }
}
