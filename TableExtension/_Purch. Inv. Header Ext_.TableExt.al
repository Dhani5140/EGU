tableextension 50106 "Purch. Inv. Header Ext" extends "Purch. Inv. Header"
{
    fields
    {
        // Standar tidak ada di Purch. Inv. Header; diisi saat posting dari Requested Receipt Date (MII Subscriber)
        field(50100; "Request Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
}
