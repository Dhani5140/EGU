page 50106 "PR Material Subform"
{
    PageType = ListPart;
    SourceTable = "PR Material Line";
    SourceTableView = sorting("Purchase Req. No.", "Line No.");
    AutoSplitKey = true;
    DelayedInsert = true;
    RefreshOnActivate = TRUE;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Purchase Req. No."; Rec."Purchase Req. No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Material Req. No."; Rec."Material Req. No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Material Request asal baris ini. Satu PR bisa berisi baris dari beberapa MR.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = ALL;
                    Editable = true;
                    trigger OnValidate()
                    begin
                        IF Rec.Type = Rec.Type::Item THEN
                            gBolEditable := FALSE
                        ELSE
                            gBolEditable := TRUE;
                        CurrPage.Update;
                    end;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = all;
                    Editable = gBolQtyEditable;
                }

                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;
                }

                // field("Item No."; Rec."Item No.")
                // {
                //     ApplicationArea = All;
                //     Editable = gBolEditable;

                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         lRecItem: Record Item;
                //         lRecHeader: Record "PR Material Header";
                //         lPageItemList: Page "Item List";
                //     begin

                //         if Rec.Type = Rec.Type::Item then begin


                //             if lRecHeader.Get(Rec."Purchase Req. No.") then begin
                //                 lRecItem.Reset();


                //                 if lRecHeader."Item Category Code" <> '' then
                //                     lRecItem.SetRange("Item Category Code", lRecHeader."Item Category Code");
                //             end;


                //             lPageItemList.SetTableView(lRecItem);
                //             lPageItemList.LookupMode(true);

                //             if lPageItemList.RunModal() = Action::LookupOK then begin
                //                 lPageItemList.GetRecord(lRecItem);


                //                 Rec.Validate("Item No.", lRecItem."No.");
                //                 CurrPage.Update(true);
                //             end;


                //             exit(true);
                //         end;


                //         exit(false);
                //     end;
                // }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = all;
                    Editable = gBolEditable;
                }
                field(Description; Rec."Description")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = all;
                    Editable = gBolEditable;
                    Caption = 'Remarks PR';
                }
                field(Quantity; Rec."Quantity")
                {
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 5;
                    Editable = gBolEditable;
                    ShowMandatory = TRUE;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE();
                    end;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;
                }
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;
                }
                field("Promised Receipt Date"; Rec."Promised Receipt Date")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE();
                    end;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Qty to PO"; Rec."Qty to PO")
                {
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 5;
                    Editable = gBolQtyEditable;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE();
                    end;
                }
                field("Qty to RFQ"; Rec."Qty to RFQ")
                {
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 5;
                    Editable = gBolQtyEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE();
                    end;
                }
                field("Qty Transferred to PO"; Rec."Qty Transferred to PO")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Qty On PO"; Rec."Total Qty On PO")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Editable = gBolEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Editable = FALSE;
                    ToolTip = 'Specifies the value of the Total Qty On PO field.';
                }
                field("Total Qty On RFQ"; Rec."Total Qty On RFQ")
                {
                    ApplicationArea = All;
                    Editable = FALSE;
                    ToolTip = 'Specifies the value of the Total Qty On RFQ field.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,1';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,2';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,3';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,4';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 5 Code"; Rec."Shortcut Dimension 5 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,5';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 6 Code"; Rec."Shortcut Dimension 6 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,6';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 7 Code"; Rec."Shortcut Dimension 7 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,7';
                    Editable = gBolEditable;
                }
                field("Shortcut Dimension 8 Code"; Rec."Shortcut Dimension 8 Code")
                {
                    ApplicationArea = all;
                    Caption = '1,2,8';
                    Editable = gBolEditable;
                }
                field("Purchase Budget Name"; Rec."Purchase Budget Name")
                {
                    ApplicationArea = all;
                }
                field("Budgeted Quantity"; Rec."Budgeted Quantity")
                {
                    ApplicationArea = all;
                }
                field("Purchase Budget"; Rec."Purchase Budget")
                {
                    ApplicationArea = all;
                }
                field("Purchase Budget2"; Rec."Purchase Budget2")
                {
                    ApplicationArea = all;
                }

                field("GL Budget Name"; Rec."GL Budget Name")
                {
                    ApplicationArea = all;
                }

                field("G/L Account No."; Rec."G/L Account No.")
                {
                    ApplicationArea = all;
                }
                field("GL Available Budget"; Rec."GL Available Budget")
                {
                    ApplicationArea = all;
                }
                field("GL Budgeted Amount"; Rec."GL Budgeted Amount")
                {
                    ApplicationArea = all;
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            // action(Check)
            // {
            //     ApplicationArea = suite;
            //     Caption = 'Open Page MR';
            //     Ellipsis = true;
            //     Image = Document;

            //     trigger OnAction()
            //     var
            //         MR: Record "Material Req. Header";
            //     begin
            //         MR.SetRange("Material Req. No.", REC."Material Req. No.");
            //         PAGE.RUN(50150, MR);
            //     end;
            // }
            action(FillQtyToPO)
            {
                ApplicationArea = All;
                Caption = 'Isi Qty to PO = Sisa';
                Image = SuggestLines;

                trigger OnAction()
                var
                    lRecPRHeader: Record "PR Material Header";
                    lCUPRFunct: Codeunit "PR Material Function";
                begin
                    IF lRecPRHeader.GET(Rec."Purchase Req. No.") THEN
                        lCUPRFunct.FillQtyToPO(lRecPRHeader);
                    CurrPage.UPDATE(false);
                end;
            }
            action(ClearQtyToPO)
            {
                ApplicationArea = All;
                Caption = 'Kosongkan Qty to PO';
                Image = ClearFilter;

                trigger OnAction()
                var
                    lRecPRLine: Record "PR Material Line";
                begin
                    lRecPRLine.SETRANGE("Purchase Req. No.", Rec."Purchase Req. No.");
                    IF lRecPRLine.FINDSET(TRUE) THEN
                        REPEAT
                            lRecPRLine."Qty to PO" := 0;
                            lRecPRLine."Qty to RFQ" := 0;
                            lRecPRLine.MODIFY(TRUE);
                        UNTIL lRecPRLine.NEXT = 0;
                    CurrPage.UPDATE(false);
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        gBolEditable := TRUE;
    end;

    trigger OnAfterGetRecord()
    //AFTER
    // begin
    //     Rec.CalcFields(Status);
    //     IF Rec.Status = Rec.Status::Open THEN BEGIN
    //         gBolEditable := TRUE;
    //     END
    //     ELSE BEGIN
    //         gBolEditable := FALSE;
    //     END;
    // end;

    begin
        Rec.CalcFields(Status);

        gBolEditable := (Rec.Status = Rec.Status::Open);

        // kolom qty boleh diisi saat Open, Released, DAN Processed (partial)
        gBolQtyEditable := Rec.Status IN [Rec.Status::Open,
                                          Rec.Status::Released,
                                          Rec.Status::Processed];
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        lRecPRHeader: Record "PR Material Header";
    begin
        Rec.Type := Rec.Type::Item;
        if lRecPRHeader.Get(Rec."Purchase Req. No.") then begin
            // Ini yang membuat TableRelation di tabel Anda bisa langsung bekerja memfilter Item!
            Rec."Item Category Code" := lRecPRHeader."Item Category Code";
        end;
    end;

    var
        gBolEditable: Boolean;

        gBolQtyEditable: Boolean;
}
