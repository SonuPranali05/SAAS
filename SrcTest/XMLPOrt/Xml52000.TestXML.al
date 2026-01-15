xmlport 52000 TestXML
{
    Format = XML;
    Direction = Export;

    //TextEncoding = UTF8;
    UseRequestPage = True;
    //TableSeparator = '';
    Caption = 'TestXML';


    DefaultFieldsValidation = true;
    Namespaces = "bc" = 'urn:bc:schema:all" xmlns:bcField="urn:bc:schema:field" xmlns:bcTable="urn:bc:schema:table';
    // DefaultNamespace = 'urn:bc:schema:all" xmlns:bcField="urn:bc:schema:field" xmlns:bcTable="urn:bc:schema:table';
    Encoding = UTF16;
    FileName = 'TestXML.xml';
    Description = 'Pranalis first XML';

    schema
    {
        textelement(RootNodeName)
        {
            // NamespacePrefix = 'SA';
            //  XmlName = 'Textele';
            textattribute(City)
            {
                XmlName = 'Citysee';
                Description = 'City Desc';
            }
            tableelement(Customer; "Customer")
            {
                XmlName = 'CustomerSee';
                fieldelement(No; Customer."No.")
                {
                    textattribute(PhoneNo)
                    { }

                    fieldattribute(Name; Customer.Name)
                    {

                    }
                    textattribute(Copy)
                    { }
                    fieldelement(Address; Customer.Address)
                    {

                    }

                }

            }
            // textelement(Country)
            // {
            //     NamespacePrefix = 'CA';
            // }

        }
    }

}
