namespace RFQ.vendor_List;
using Microsoft.Purchases.Vendor;
using Microsoft.Foundation.Shipping;
using Microsoft.Sales.Customer;
using Microsoft.Foundation.PaymentTerms;
table 50118 RFQ_Vendor_
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Modul MR/PR/RFQ/Vendor Selection dinonaktifkan di EGU. Tabel dipertahankan hanya untuk data & integrasi.';
    ObsoleteTag = '1.0.0.60';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No. RFQ Vendor"; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = TRUE;
        }
        field(2; "RFQ No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No." where(Blocked = const(" "));

        }
        field(4; "Vendor Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Total Quote Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("RFQ Line"."Total Amount" where("RFQ No." = Field("RFQ No."), "Vendor No." = field("Vendor No.")));
        }
        field(7; "Status RFQ"; Enum "PR Module Status")
        {
            FieldClass = FlowField;
            CalcFormula = lookup("RFQ Header".Status WHERE("RFQ No." = field("RFQ No.")));
        }
        field(8; "Payment Terms Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payment Terms";

        }
        field(9; "Payment Terms Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Ship-to Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer;

        }
        field(11; "Ship-to Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Shipping Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Shipment Method Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Shipment Method";

        }
        field(14; "Shipment Method Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        // field(15; "Check Win"; Boolean)
        // {
        //     DataClassification = ToBeClassified;

        //     trigger OnValidate()
        //     var
        //         lRec: Record "RFQ Line";
        //         lRecRFQVendor: Record "RFQ Vendor List";
        //     begin
        //         IF "Check Win" THEN BEGIN
        //             IF xRec."Check Win" = FALSE THEN BEGIN
        //                 lRecRFQVendor.RESET;
        //                 lRecRFQVendor.SETRANGE("RFQ No.", "RFQ No.");
        //                 lRecRFQVendor.SETFILTER("Entry No. RFQ Vendor", '<>%1', "Entry No. RFQ Vendor");
        //                 lRecRFQVendor.SETRANGE("Check Win", TRUE);
        //                 IF lRecRFQVendor.FINDFIRST THEN BEGIN
        //                     lRecRFQVendor."Check Win" := FALSE;
        //                     lRecRFQVendor.Modify();
        //                 END;
        //             END;
        //             gCURFQFunct.updWinAllRFQLine(Rec, TRUE);
        //         END
        //         ELSE BEGIN
        //             gCURFQFunct.updWinAllRFQLine(Rec, FALSE);
        //         END;
        //     end;
        // }
    }
    keys
    {
        key(PK; "RFQ No.", "Entry No. RFQ Vendor")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Vendor No.", "Vendor Name")
        {
        }
    }

// procedure checkVendorExist()
    // var
    //     lRec: Record "RFQ Vendor List";
    // begin
    //     lRec.RESET;
    //     lRec.SETRANGE(lRec."RFQ No.", Rec."RFQ No.");
    //     lRec.SetRange(lRec."Vendor No.", Rec."Vendor No.");
    //     lRec.SETFILTER(lRec."Entry No. RFQ Vendor", '<>%1', Rec."Entry No. RFQ Vendor");
    //     IF lRec.FINDFIRST THEN ERROR('Vendor %1 already chosen, you must choose different vendor', Rec."Vendor No.");
    // end;

// procedure checkCountLine()
    // var
    //     lRec: Record "RFQ Vendor List";
    // begin
    //     lRec.RESET;
    //     lRec.SETRANGE("RFQ No.", Rec."RFQ No.");
    //     IF lRec.COUNT >= 3 THEN BEGIN
    //         ERROR('Only max %1 vendor can be added', 3);
    //     END;
    // end;

}
