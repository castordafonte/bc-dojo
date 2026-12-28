codeunit 88102 "DOJ Exercise Checks"
{
    var TempCheckBuffer: Record "DOJ Check Buffer" temporary;
    StartedAt: DateTime;
    CustomerCreatedTxt: Label 'You created a customer', Comment = 'ESP="Ha creado un cliente"';
    ItemCreatedTxt: Label 'You created an item', Comment = 'ESP="Ha creado un producto"';
    VendorCreatedTxt: Label 'You created a vendor', Comment = 'ESP="Ha creado un proveedor"';
    HasNameTxt: Label 'It has a name', Comment = 'ESP="Tiene nombre"';
    HasAddressTxt: Label 'It has an address and a city', Comment = 'ESP="Tiene dirección y población"';
    HasGenBusPostingGroupTxt: Label 'It has a general business posting group', Comment = 'ESP="Tiene grupo contable de negocio"';
    HasCustomerPostingGroupTxt: Label 'It has a customer posting group', Comment = 'ESP="Tiene grupo contable de cliente"';
    HasVendorPostingGroupTxt: Label 'It has a vendor posting group', Comment = 'ESP="Tiene grupo contable de proveedor"';
    HasPaymentTermsTxt: Label 'It has payment terms', Comment = 'ESP="Tiene términos de pago"';
    HasDescriptionTxt: Label 'It has a description', Comment = 'ESP="Tiene descripción"';
    HasBaseUnitOfMeasureTxt: Label 'It has a base unit of measure', Comment = 'ESP="Tiene unidad de medida base"';
    HasUnitPriceTxt: Label 'It has a unit price', Comment = 'ESP="Tiene precio de venta"';
    HasGenProdPostingGroupTxt: Label 'It has a general product posting group', Comment = 'ESP="Tiene grupo contable de producto"';
    HasInventoryPostingGroupTxt: Label 'It has an inventory posting group', Comment = 'ESP="Tiene grupo contable de inventario"';
    SalesInvoicePostedTxt: Label 'You posted a sales invoice', Comment = 'ESP="Ha registrado una factura de venta"';
    PurchaseInvoicePostedTxt: Label 'You posted a purchase invoice', Comment = 'ESP="Ha registrado una factura de compra"';
    HasItemLineTxt: Label 'It has an item line', Comment = 'ESP="Tiene una línea de producto"';
    HasAmountTxt: Label 'It has an amount', Comment = 'ESP="Tiene importe"';
    OrderShippedTxt: Label 'You shipped a sales order', Comment = 'ESP="Ha enviado un pedido de venta"';
    OrderInvoicedTxt: Label 'You invoiced the same order', Comment = 'ESP="Ha facturado el mismo pedido"';
    PaymentPostedTxt: Label 'You posted a customer payment', Comment = 'ESP="Ha registrado un cobro de cliente"';
    CreditMemoPostedTxt: Label 'You posted a sales credit memo', Comment = 'ESP="Ha registrado un abono de venta"';
    EntryClosedTxt: Label 'Its customer entry is closed', Comment = 'ESP="Su movimiento de cliente está cerrado"';
    AppliedToInvoiceTxt: Label 'It is applied to an invoice', Comment = 'ESP="Está liquidado contra una factura"';
    InvoiceCancelledTxt: Label 'You cancelled a posted sales invoice', Comment = 'ESP="Ha cancelado una factura de venta registrada"';
    CorrectiveCreditMemoTxt: Label 'A corrective credit memo was posted', Comment = 'ESP="Se ha registrado el abono corrector"';
    GenProdPostingGroupCreatedTxt: Label 'You created a general product posting group', Comment = 'ESP="Ha creado un grupo contable de producto"';
    GeneralPostingSetupTxt: Label 'It has a general posting setup line', Comment = 'ESP="Tiene una línea de configuración de grupos contables"';
    CustomerPostingGroupCreatedTxt: Label 'You created a customer posting group', Comment = 'ESP="Ha creado un grupo contable de cliente"';
    AssignedToCustomerTxt: Label 'It is assigned to a customer', Comment = 'ESP="Está asignado a un cliente"';
    VATPostingSetupCreatedTxt: Label 'You created a VAT posting setup combination', Comment = 'ESP="Ha creado una combinación de configuración de IVA"';
    FiscalYearClosedTxt: Label 'You closed a fiscal year', Comment = 'ESP="Ha cerrado un ejercicio contable"';
    ClosingEntriesPostedTxt: Label 'You posted the closing entries of the income statement', Comment = 'ESP="Ha registrado los movimientos de cierre de resultados"';
    OrderReceivedTxt: Label 'You received a purchase order', Comment = 'ESP="Ha recibido un pedido de compra"';
    ReceivedInPartsTxt: Label 'It was received in two or more parts', Comment = 'ESP="Se ha recibido en dos o más veces"';
    VendorPaymentPostedTxt: Label 'You posted a vendor payment', Comment = 'ESP="Ha registrado un pago a proveedor"';
    VendorEntryClosedTxt: Label 'Its vendor entry is closed', Comment = 'ESP="Su movimiento de proveedor está cerrado"';
    BankReconciliationPostedTxt: Label 'You posted a bank account reconciliation', Comment = 'ESP="Ha registrado una conciliación bancaria"';
    HasMatchedLineTxt: Label 'It has a statement line matched with a bank ledger entry', Comment = 'ESP="Tiene una línea de extracto relacionada con un movimiento de banco"';
    MandatoryDimensionTxt: Label 'You made a dimension mandatory for a customer', Comment = 'ESP="Ha hecho obligatoria una dimensión para un cliente"';
    InvoiceForCustomerTxt: Label 'You posted a sales invoice to that customer', Comment = 'ESP="Ha registrado una factura de venta a ese cliente"';
    InvoiceHasDimensionTxt: Label 'The invoice has a value for that dimension', Comment = 'ESP="La factura tiene un valor en esa dimensión"';
    VATSettlementPostedTxt: Label 'You posted a VAT settlement', Comment = 'ESP="Ha registrado una liquidación de IVA"';
    VATEntriesSettledTxt: Label 'It settled VAT entries', Comment = 'ESP="Ha liquidado movimientos de IVA"';
    HasValueLbl: Label 'It has a value in %1', Comment = 'ESP="Tiene valor en %1", %1 = Field caption';
    SetupHasValueLbl: Label 'The setup has a value in %1', Comment = 'ESP="La configuración tiene valor en %1", %1 = Field caption';
    RecordLbl: Label '%1: %2', Locked = true;
    NoOlderOpenYearTxt: Label 'No earlier fiscal year is still open', Comment = 'ESP="No queda abierto ningún ejercicio anterior"';
    OnClosingDateTxt: Label 'They are dated on a closing date', Comment = 'ESP="Llevan fecha de cierre"';
    /// <summary>
    /// Checks the result of an exercise in the tables of the company. Only records that the current user created or changed
    /// since ExerciseStartedAt count, so the data that was already in the company never passes an exercise.
    /// Returns true when every check passes, and the result of each check in CheckBuffer.
    /// </summary>
    procedure Check(Exercise: Enum "DOJ Exercise"; ExerciseStartedAt: DateTime; var CheckBuffer: Record "DOJ Check Buffer" temporary): Boolean
    begin
        TempCheckBuffer.Reset();
        TempCheckBuffer.DeleteAll();
        StartedAt := ExerciseStartedAt;
        case Exercise of Exercise::"Create Customer": CheckCreateCustomer();
        Exercise::"Create Item": CheckCreateItem();
        Exercise::"Create Vendor": CheckCreateVendor();
        Exercise::"Post Sales Invoice": CheckPostSalesInvoice();
        Exercise::"Post Purchase Invoice": CheckPostPurchaseInvoice();
        Exercise::"Ship and Invoice Order": CheckShipAndInvoiceOrder();
        Exercise::"Apply Customer Payment": CheckApplyCustomerPayment();
        Exercise::"Post Applied Credit Memo": CheckPostAppliedCreditMemo();
        Exercise::"Cancel Posted Invoice": CheckCancelPostedInvoice();
        Exercise::"Set Up Gen. Posting": CheckSetUpGenPosting();
        Exercise::"Set Up Customer Posting Group": CheckSetUpCustomerPostingGroup();
        Exercise::"Set Up VAT Posting": CheckSetUpVATPosting();
        Exercise::"Close Fiscal Year": CheckCloseFiscalYear();
        Exercise::"Close Income Statement": CheckCloseIncomeStatement();
        Exercise::"Receive Order in Two Parts": CheckReceiveInTwoParts();
        Exercise::"Apply Vendor Payment": CheckApplyVendorPayment();
        Exercise::"Reconcile Bank Account": CheckReconcileBankAccount();
        Exercise::"Make Dimension Mandatory": CheckMakeDimensionMandatory();
        Exercise::"Post VAT Settlement": CheckPostVATSettlement();
        end;
        CheckBuffer.Copy(TempCheckBuffer, true);
        TempCheckBuffer.SetRange(Passed, false);
        exit(TempCheckBuffer.IsEmpty());
    end;
    local procedure CheckCreateCustomer()
    var
        Customer: Record Customer;
    begin
        Customer.SetRange(SystemCreatedBy, UserSecurityId());
        Customer.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(CustomerCreatedTxt, Customer.FindLast(), Customer."No." + ' ' + Customer.Name) then exit;
        AddCheck(HasNameTxt, Customer.Name <> '');
        AddCheck(HasAddressTxt, (Customer.Address <> '') and (Customer.City <> ''));
        AddCheck(HasGenBusPostingGroupTxt, Customer."Gen. Bus. Posting Group" <> '');
        AddCheck(HasCustomerPostingGroupTxt, Customer."Customer Posting Group" <> '');
        AddCheck(HasPaymentTermsTxt, Customer."Payment Terms Code" <> '');
    end;
    local procedure CheckCreateItem()
    var
        Item: Record Item;
    begin
        Item.SetRange(SystemCreatedBy, UserSecurityId());
        Item.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(ItemCreatedTxt, Item.FindLast(), Item."No." + ' ' + Item.Description) then exit;
        AddCheck(HasDescriptionTxt, Item.Description <> '');
        AddCheck(HasBaseUnitOfMeasureTxt, Item."Base Unit of Measure" <> '');
        AddCheck(HasUnitPriceTxt, Item."Unit Price" > 0);
        AddCheck(HasGenProdPostingGroupTxt, Item."Gen. Prod. Posting Group" <> '');
        AddCheck(HasInventoryPostingGroupTxt, Item."Inventory Posting Group" <> '');
    end;
    local procedure CheckCreateVendor()
    var
        Vendor: Record Vendor;
    begin
        Vendor.SetRange(SystemCreatedBy, UserSecurityId());
        Vendor.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(VendorCreatedTxt, Vendor.FindLast(), Vendor."No." + ' ' + Vendor.Name) then exit;
        AddCheck(HasNameTxt, Vendor.Name <> '');
        AddCheck(HasGenBusPostingGroupTxt, Vendor."Gen. Bus. Posting Group" <> '');
        AddCheck(HasVendorPostingGroupTxt, Vendor."Vendor Posting Group" <> '');
        AddCheck(HasPaymentTermsTxt, Vendor."Payment Terms Code" <> '');
    end;
    local procedure CheckPostSalesInvoice()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceHeader.SetRange(SystemCreatedBy, UserSecurityId());
        SalesInvoiceHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(SalesInvoicePostedTxt, SalesInvoiceHeader.FindLast(), SalesInvoiceHeader."No.") then exit;
        SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
        SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::Item);
        AddCheck(HasItemLineTxt, not SalesInvoiceLine.IsEmpty());
        SalesInvoiceHeader.CalcFields(Amount);
        AddCheck(HasAmountTxt, SalesInvoiceHeader.Amount > 0);
    end;
    local procedure CheckPostPurchaseInvoice()
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        PurchInvHeader.SetRange(SystemCreatedBy, UserSecurityId());
        PurchInvHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(PurchaseInvoicePostedTxt, PurchInvHeader.FindLast(), PurchInvHeader."No.") then exit;
        PurchInvHeader.CalcFields(Amount);
        AddCheck(HasAmountTxt, PurchInvHeader.Amount > 0);
        PurchInvLine.SetRange("Document No.", PurchInvHeader."No.");
        PurchInvLine.SetRange(Type, PurchInvLine.Type::Item);
        AddCheck(HasItemLineTxt, not PurchInvLine.IsEmpty());
    end;
    local procedure CheckShipAndInvoiceOrder()
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        SalesShipmentHeader.SetRange(SystemCreatedBy, UserSecurityId());
        SalesShipmentHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        SalesShipmentHeader.SetFilter("Order No.", '<>%1', '');
        if not AddRecordCheck(OrderShippedTxt, SalesShipmentHeader.FindLast(), SalesShipmentHeader."Order No.") then exit;
        SalesInvoiceHeader.SetRange(SystemCreatedBy, UserSecurityId());
        SalesInvoiceHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        SalesInvoiceHeader.SetRange("Order No.", SalesShipmentHeader."Order No.");
        AddCheck(OrderInvoicedTxt, not SalesInvoiceHeader.IsEmpty());
    end;
    local procedure CheckApplyCustomerPayment()
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        CustLedgerEntry.SetRange(SystemCreatedBy, UserSecurityId());
        CustLedgerEntry.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Payment);
        if not AddRecordCheck(PaymentPostedTxt, CustLedgerEntry.FindLast(), CustLedgerEntry."Document No.") then exit;
        AddCheck(EntryClosedTxt, not CustLedgerEntry.Open);
        AddCheck(AppliedToInvoiceTxt, IsAppliedToInvoice(CustLedgerEntry));
    end;
    local procedure CheckPostAppliedCreditMemo()
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        SalesCrMemoHeader.SetRange(SystemCreatedBy, UserSecurityId());
        SalesCrMemoHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(CreditMemoPostedTxt, SalesCrMemoHeader.FindLast(), SalesCrMemoHeader."No.") then exit;
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::"Credit Memo");
        CustLedgerEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
        if not CustLedgerEntry.FindFirst() then CustLedgerEntry.Open := true;
        AddCheck(EntryClosedTxt, not CustLedgerEntry.Open);
        AddCheck(AppliedToInvoiceTxt, IsAppliedToInvoice(CustLedgerEntry));
    end;
    local procedure CheckCancelPostedInvoice()
    var
        CancelledDocument: Record "Cancelled Document";
    begin
        CancelledDocument.SetRange(SystemCreatedBy, UserSecurityId());
        CancelledDocument.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        CancelledDocument.SetRange("Source ID", Database::"Sales Invoice Header");
        if not AddRecordCheck(InvoiceCancelledTxt, CancelledDocument.FindLast(), CancelledDocument."Cancelled Doc. No.") then exit;
        AddCheck(CorrectiveCreditMemoTxt, CancelledDocument."Cancelled By Doc. No." <> '');
    end;
    local procedure CheckSetUpGenPosting()
    var
        GenProductPostingGroup: Record "Gen. Product Posting Group";
        GeneralPostingSetup: Record "General Posting Setup";
    begin
        GenProductPostingGroup.SetRange(SystemCreatedBy, UserSecurityId());
        GenProductPostingGroup.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(GenProdPostingGroupCreatedTxt, GenProductPostingGroup.FindLast(), GenProductPostingGroup.Code) then exit;
        GeneralPostingSetup.SetRange("Gen. Prod. Posting Group", GenProductPostingGroup.Code);
        if not AddCheck(GeneralPostingSetupTxt, GeneralPostingSetup.FindFirst()) then exit;
        // Any line of the new group with complete accounts is enough; the first one decides otherwise.
        GeneralPostingSetup.SetFilter("Sales Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("Purch. Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("COGS Account", '<>%1', '');
        if GeneralPostingSetup.FindFirst() then;
        // Field captions follow the language and country version of the user, as on the setup page.
        AddCheck(StrSubstNo(SetupHasValueLbl, GeneralPostingSetup.FieldCaption("Sales Account")), GeneralPostingSetup."Sales Account" <> '');
        AddCheck(StrSubstNo(SetupHasValueLbl, GeneralPostingSetup.FieldCaption("Purch. Account")), GeneralPostingSetup."Purch. Account" <> '');
        AddCheck(StrSubstNo(SetupHasValueLbl, GeneralPostingSetup.FieldCaption("COGS Account")), GeneralPostingSetup."COGS Account" <> '');
    end;
    local procedure CheckSetUpCustomerPostingGroup()
    var
        CustomerPostingGroup: Record "Customer Posting Group";
        Customer: Record Customer;
    begin
        CustomerPostingGroup.SetRange(SystemCreatedBy, UserSecurityId());
        CustomerPostingGroup.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(CustomerPostingGroupCreatedTxt, CustomerPostingGroup.FindLast(), CustomerPostingGroup.Code) then exit;
        AddCheck(StrSubstNo(HasValueLbl, CustomerPostingGroup.FieldCaption("Receivables Account")), CustomerPostingGroup."Receivables Account" <> '');
        Customer.SetRange("Customer Posting Group", CustomerPostingGroup.Code);
        AddCheck(AssignedToCustomerTxt, not Customer.IsEmpty());
    end;
    local procedure CheckSetUpVATPosting()
    var
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        VATPostingSetup.SetRange(SystemCreatedBy, UserSecurityId());
        VATPostingSetup.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(VATPostingSetupCreatedTxt, VATPostingSetup.FindLast(), VATPostingSetup."VAT Bus. Posting Group" + ' / ' + VATPostingSetup."VAT Prod. Posting Group") then exit;
        AddCheck(StrSubstNo(HasValueLbl, VATPostingSetup.FieldCaption("VAT %")), VATPostingSetup."VAT %" > 0);
        AddCheck(StrSubstNo(HasValueLbl, VATPostingSetup.FieldCaption("Sales VAT Account")), VATPostingSetup."Sales VAT Account" <> '');
        AddCheck(StrSubstNo(HasValueLbl, VATPostingSetup.FieldCaption("Purchase VAT Account")), VATPostingSetup."Purchase VAT Account" <> '');
    end;
    local procedure CheckCloseFiscalYear()
    var
        AccountingPeriod: Record "Accounting Period";
        OlderAccountingPeriod: Record "Accounting Period";
    begin
        // Close Year changes existing periods, so the check looks at who modified them, not who created them.
        AccountingPeriod.SetRange(SystemModifiedBy, UserSecurityId());
        AccountingPeriod.SetFilter(SystemModifiedAt, '>=%1', StartedAt);
        AccountingPeriod.SetRange("New Fiscal Year", true);
        AccountingPeriod.SetRange(Closed, true);
        if not AddRecordCheck(FiscalYearClosedTxt, AccountingPeriod.FindLast(), Format(Date2DMY(AccountingPeriod."Starting Date", 3))) then exit;
        // The oldest open year must be closed first; Business Central allows closing years out of order.
        OlderAccountingPeriod.SetRange("New Fiscal Year", true);
        OlderAccountingPeriod.SetRange(Closed, false);
        OlderAccountingPeriod.SetFilter("Starting Date", '<%1', AccountingPeriod."Starting Date");
        AddCheck(NoOlderOpenYearTxt, OlderAccountingPeriod.IsEmpty());
    end;
    local procedure CheckCloseIncomeStatement()
    var
        SourceCodeSetup: Record "Source Code Setup";
        GLRegister: Record "G/L Register";
        GLEntry: Record "G/L Entry";
    begin
        SourceCodeSetup.Get();
        GLRegister.SetRange(SystemCreatedBy, UserSecurityId());
        GLRegister.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        GLRegister.SetRange("Source Code", SourceCodeSetup."Close Income Statement");
        if not AddRecordCheck(ClosingEntriesPostedTxt, (SourceCodeSetup."Close Income Statement" <> '') and GLRegister.FindLast(), Format(GLRegister."No.")) then exit;
        if GLEntry.Get(GLRegister."From Entry No.") then;
        AddCheck(OnClosingDateTxt, (GLEntry."Posting Date" <> 0D) and (GLEntry."Posting Date" = ClosingDate(GLEntry."Posting Date")));
    end;
    local procedure CheckReceiveInTwoParts()
    var
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchInvHeader: Record "Purch. Inv. Header";
        OrderNo: Code[20];
    begin
        PurchRcptHeader.SetRange(SystemCreatedBy, UserSecurityId());
        PurchRcptHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        PurchRcptHeader.SetFilter("Order No.", '<>%1', '');
        if not AddRecordCheck(OrderReceivedTxt, PurchRcptHeader.FindLast(), PurchRcptHeader."Order No.") then exit;
        OrderNo := PurchRcptHeader."Order No.";
        PurchRcptHeader.SetRange("Order No.", OrderNo);
        AddCheck(ReceivedInPartsTxt, PurchRcptHeader.Count() > 1);
        PurchInvHeader.SetRange(SystemCreatedBy, UserSecurityId());
        PurchInvHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        PurchInvHeader.SetRange("Order No.", OrderNo);
        AddCheck(OrderInvoicedTxt, not PurchInvHeader.IsEmpty());
    end;
    local procedure CheckApplyVendorPayment()
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        VendorLedgerEntry.SetRange(SystemCreatedBy, UserSecurityId());
        VendorLedgerEntry.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        VendorLedgerEntry.SetRange("Document Type", VendorLedgerEntry."Document Type"::Payment);
        if not AddRecordCheck(VendorPaymentPostedTxt, VendorLedgerEntry.FindLast(), VendorLedgerEntry."Document No.") then exit;
        AddCheck(VendorEntryClosedTxt, not VendorLedgerEntry.Open);
        AddCheck(AppliedToInvoiceTxt, IsAppliedToPurchaseInvoice(VendorLedgerEntry));
    end;
    local procedure CheckReconcileBankAccount()
    var
        BankAccountStatement: Record "Bank Account Statement";
        BankAccountStatementLine: Record "Bank Account Statement Line";
    begin
        BankAccountStatement.SetRange(SystemCreatedBy, UserSecurityId());
        BankAccountStatement.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        if not AddRecordCheck(BankReconciliationPostedTxt, BankAccountStatement.FindLast(), BankAccountStatement."Bank Account No." + ' ' + BankAccountStatement."Statement No.") then exit;
        BankAccountStatementLine.SetRange("Bank Account No.", BankAccountStatement."Bank Account No.");
        BankAccountStatementLine.SetRange("Statement No.", BankAccountStatement."Statement No.");
        BankAccountStatementLine.SetFilter("Applied Entries", '>%1', 0);
        AddCheck(HasMatchedLineTxt, not BankAccountStatementLine.IsEmpty());
    end;
    local procedure CheckMakeDimensionMandatory()
    var
        DefaultDimension: Record "Default Dimension";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        DimensionSetEntry: Record "Dimension Set Entry";
    begin
        // The default dimension may already exist and only have its value posting changed, so modifications count.
        DefaultDimension.SetRange(SystemModifiedBy, UserSecurityId());
        DefaultDimension.SetFilter(SystemModifiedAt, '>=%1', StartedAt);
        DefaultDimension.SetRange("Table ID", Database::Customer);
        DefaultDimension.SetFilter("No.", '<>%1', '');
        DefaultDimension.SetRange("Value Posting", DefaultDimension."Value Posting"::"Code Mandatory");
        if not AddRecordCheck(MandatoryDimensionTxt, DefaultDimension.FindLast(), DefaultDimension."No." + ' ' + DefaultDimension."Dimension Code") then exit;
        SalesInvoiceHeader.SetRange(SystemCreatedBy, UserSecurityId());
        SalesInvoiceHeader.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        SalesInvoiceHeader.SetRange("Bill-to Customer No.", DefaultDimension."No.");
        if not AddCheck(InvoiceForCustomerTxt, SalesInvoiceHeader.FindLast()) then exit;
        AddCheck(InvoiceHasDimensionTxt, DimensionSetEntry.Get(SalesInvoiceHeader."Dimension Set ID", DefaultDimension."Dimension Code"));
    end;
    local procedure CheckPostVATSettlement()
    var
        SourceCodeSetup: Record "Source Code Setup";
        GLRegister: Record "G/L Register";
        VATEntry: Record "VAT Entry";
    begin
        SourceCodeSetup.Get();
        GLRegister.SetRange(SystemCreatedBy, UserSecurityId());
        GLRegister.SetFilter(SystemCreatedAt, '>=%1', StartedAt);
        GLRegister.SetRange("Source Code", SourceCodeSetup."VAT Settlement");
        if not AddRecordCheck(VATSettlementPostedTxt, (SourceCodeSetup."VAT Settlement" <> '') and GLRegister.FindLast(), Format(GLRegister."No.")) then exit;
        VATEntry.SetRange("Entry No.", GLRegister."From VAT Entry No.", GLRegister."To VAT Entry No.");
        VATEntry.SetRange(Type, VATEntry.Type::Settlement);
        AddCheck(VATEntriesSettledTxt, (GLRegister."From VAT Entry No." <> 0) and not VATEntry.IsEmpty());
    end;
    local procedure IsAppliedToPurchaseInvoice(VendorLedgerEntry: Record "Vendor Ledger Entry"): Boolean
    var
        InvoiceVendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        // The entry posted last closes the other one, so the link can point in either direction.
        if VendorLedgerEntry."Closed by Entry No." <> 0 then
            if InvoiceVendorLedgerEntry.Get(VendorLedgerEntry."Closed by Entry No.") then
                if InvoiceVendorLedgerEntry."Document Type" = InvoiceVendorLedgerEntry."Document Type"::Invoice then
                    exit(true);
        InvoiceVendorLedgerEntry.Reset();
        InvoiceVendorLedgerEntry.SetRange("Closed by Entry No.", VendorLedgerEntry."Entry No.");
        InvoiceVendorLedgerEntry.SetRange("Document Type", InvoiceVendorLedgerEntry."Document Type"::Invoice);
        exit((VendorLedgerEntry."Entry No." <> 0) and not InvoiceVendorLedgerEntry.IsEmpty());
    end;
    local procedure IsAppliedToInvoice(CustLedgerEntry: Record "Cust. Ledger Entry"): Boolean
    var
        InvoiceCustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        // The entry posted last closes the other one, so the link can point in either direction.
        if CustLedgerEntry."Closed by Entry No." <> 0 then
            if InvoiceCustLedgerEntry.Get(CustLedgerEntry."Closed by Entry No.") then
                if InvoiceCustLedgerEntry."Document Type" = InvoiceCustLedgerEntry."Document Type"::Invoice then exit(true);
        InvoiceCustLedgerEntry.Reset();
        InvoiceCustLedgerEntry.SetRange("Closed by Entry No.", CustLedgerEntry."Entry No.");
        InvoiceCustLedgerEntry.SetRange("Document Type", InvoiceCustLedgerEntry."Document Type"::Invoice);
        exit((CustLedgerEntry."Entry No." <> 0) and not InvoiceCustLedgerEntry.IsEmpty());
    end;
    local procedure AddRecordCheck(Description: Text; Passed: Boolean; RecordText: Text): Boolean
    begin
        // The record is named so the user knows which one the Dojo looked at when several were created.
        if Passed then exit(AddCheck(StrSubstNo(RecordLbl, Description, RecordText), true));
        exit(AddCheck(Description, false));
    end;
    local procedure AddCheck(Description: Text; Passed: Boolean): Boolean
    var
        LineNo: Integer;
    begin
        TempCheckBuffer.Reset();
        if TempCheckBuffer.FindLast() then LineNo := TempCheckBuffer."Line No.";
        TempCheckBuffer.Init();
        TempCheckBuffer."Line No." := LineNo + 1;
        TempCheckBuffer.Description := CopyStr(Description, 1, MaxStrLen(TempCheckBuffer.Description));
        TempCheckBuffer.Passed := Passed;
        TempCheckBuffer.Insert();
        exit(Passed);
    end;
}
