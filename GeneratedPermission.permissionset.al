permissionset 50100 GeneratedPermission
{
    Assignable = true;
    // MR, PR, RFQ & Vendor Selection dinonaktifkan -> logic dipindah ke _Archive_MR_PR_RFQ_Vensel.
    // Tabelnya tetap ada (ObsoleteState = Pending) hanya untuk data lama & integrasi, jadi aksesnya Read saja.
    Permissions = tabledata "Mapping COA Expense" = RIMD,
        tabledata "MII Setup" = RIMD,
        tabledata "MR Usage Category" = RIMD,
        tabledata "Unit Group Dimension" = RIMD,
        tabledata Employee_Req = R,
        tabledata "Request Dept" = R,
        tabledata "Material Req. Header" = R,
        tabledata "Material Req. Line" = R,
        tabledata "PR Material Header" = R,
        tabledata "PR Material Line" = R,
        tabledata "RFQ Header" = R,
        tabledata "RFQ Line" = R,
        tabledata "RFQ Line Details" = R,
        tabledata "RFQ Vendor List" = R,
        tabledata RFQ_Vendor_ = R,
        tabledata VendorselHead = R,
        tabledata "Vensel Header" = R,
        table "Mapping COA Expense" = X,
        table "MII Setup" = X,
        table "MR Usage Category" = X,
        table "Unit Group Dimension" = X,
        codeunit "MII Function" = X,
        codeunit "MII Subscriber" = X,
        page "MII Setup" = X;
}
