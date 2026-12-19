table 50130 Employee_Req
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    Caption = 'Employee Request';
    ReplicateData = true;
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "User Id"; Code[20])
        {
            Caption = 'User Id';
            DataClassification = ToBeClassified;
            TableRelation = User."User Name";
            ValidateTableRelation = false;

        }

        field(2; "Request Dept"; Code[20])
        {
            Caption = 'Request Dept';
            TableRelation = "Request Dept";
        }

        field(4; Default; Boolean)
        {
            Caption = 'Default';
        }

        field(5; "ADCS USER"; Code[50])
        {
            Caption = 'ADCS User';
            DataClassification = ToBeClassified;
            TableRelation = "ADCS User".Name;

        }

    }

    keys
    {
        key(PK; "User Id", "Request Dept")
        {
            Clustered = true;
        }
        key(PK2; Default)
        {

        }

    }
    fieldgroups
    {

    }

}