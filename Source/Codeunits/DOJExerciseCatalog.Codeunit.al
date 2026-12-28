codeunit 88101 "DOJ Exercise Catalog"
{
    var TradeMasterDataUrlTxt: Label 'https://learn.microsoft.com/training/modules/trade-master-data-dynamics-365-business-central/', Locked = true;
    ShipInvoiceUrlTxt: Label 'https://learn.microsoft.com/training/modules/ship-invoice-items-dynamics-365-business-central/', Locked = true;
    ReceiveInvoiceUrlTxt: Label 'https://learn.microsoft.com/training/modules/receive-invoice-dynamics-d365-business-central/', Locked = true;
    EnterPaymentsUrlTxt: Label 'https://learn.microsoft.com/training/modules/enter-payments-dynamics-365-business-central/', Locked = true;
    PostingGroupsUrlTxt: Label 'https://learn.microsoft.com/training/modules/posting-groups-dynamics-365-business-central/', Locked = true;
    VATSetupUrlTxt: Label 'https://learn.microsoft.com/dynamics365/business-central/finance-setup-vat', Locked = true;
    CloseFiscalYearUrlTxt: Label 'https://learn.microsoft.com/training/modules/close-fiscal-year-dynamics-365-business-central/', Locked = true;
    CreateCustomerTxt: Label 'Create a new customer that is ready to invoice: give it a name, an address and a city, and make sure it has a general business posting group, a customer posting group and payment terms.', Comment = 'ESP="Cree un cliente nuevo listo para facturar: póngale nombre, dirección y población, y compruebe que tiene grupo contable de negocio, grupo contable de cliente y términos de pago."';
    CreateCustomerHintTxt: Label 'On the Customers page choose New and pick a customer template. The template fills the posting groups and the payment terms for you.', Comment = 'ESP="En la página Clientes elija Nuevo y seleccione una plantilla de cliente. La plantilla rellena por usted los grupos contables y los términos de pago."';
    CreateItemTxt: Label 'Create a new item you can sell: give it a description, a base unit of measure and a unit price, and make sure it has a general product posting group and an inventory posting group.', Comment = 'ESP="Cree un producto nuevo que se pueda vender: póngale descripción, unidad de medida base y precio de venta, y compruebe que tiene grupo contable de producto y grupo contable de inventario."';
    CreateItemHintTxt: Label 'On the Items page choose New and pick an item template. Then fill in the Unit Price on the Prices & Sales FastTab.', Comment = 'ESP="En la página Productos elija Nuevo y seleccione una plantilla de producto. Después rellene el Precio venta en la ficha desplegable Precios y ventas."';
    CreateVendorTxt: Label 'Create a new vendor you can buy from: give it a name, and make sure it has a general business posting group, a vendor posting group and payment terms.', Comment = 'ESP="Cree un proveedor nuevo al que se pueda comprar: póngale nombre y compruebe que tiene grupo contable de negocio, grupo contable de proveedor y términos de pago."';
    CreateVendorHintTxt: Label 'On the Vendors page choose New and pick a vendor template. The posting groups are on the Invoicing FastTab and the payment terms on the Payments FastTab.', Comment = 'ESP="En la página Proveedores elija Nuevo y seleccione una plantilla de proveedor. Los grupos contables están en la ficha desplegable Facturación y los términos de pago en Pagos."';
    PostSalesInvoiceTxt: Label 'Sell an item to a customer with a sales invoice and post it. The invoice must have at least one item line with an amount.', Comment = 'ESP="Venda un producto a un cliente con una factura de venta y regístrela. La factura debe tener al menos una línea de producto con importe."';
    PostSalesInvoiceHintTxt: Label 'On the Sales Invoices page choose New, fill in the customer, add a line of type Item with a quantity, and choose Post.', Comment = 'ESP="En la página Facturas de venta elija Nuevo, rellene el cliente, añada una línea de tipo Producto con cantidad y elija Registrar."';
    PostPurchaseInvoiceTxt: Label 'Buy an item from a vendor with a purchase invoice and post it. Write the number of the vendor invoice and add at least one item line.', Comment = 'ESP="Compre un producto a un proveedor con una factura de compra y regístrela. Escriba el número de la factura del proveedor y añada al menos una línea de producto."';
    PostPurchaseInvoiceHintTxt: Label 'On the Purchase Invoices page choose New, fill in the vendor and the Vendor Invoice No., add a line of type Item and choose Post.', Comment = 'ESP="En la página Facturas de compra elija Nuevo, rellene el proveedor y el Nº factura proveedor, añada una línea de tipo Producto y elija Registrar."';
    ShipAndInvoiceOrderTxt: Label 'Create a sales order, ship the items and invoice the order. The Dojo looks for the shipment and the invoice of the same order.', Comment = 'ESP="Cree un pedido de venta, envíe los productos y facture el pedido. El Dojo busca el envío y la factura del mismo pedido."';
    ShipAndInvoiceOrderHintTxt: Label 'On the sales order choose Post and then Ship and Invoice. You can also ship first and invoice later.', Comment = 'ESP="En el pedido de venta elija Registrar y después Enviar y facturar. También puede enviar primero y facturar después."';
    ApplyCustomerPaymentTxt: Label 'A customer pays an open invoice. Post the payment in the cash receipt journal and apply it to the invoice so that both entries are closed.', Comment = 'ESP="Un cliente paga una factura pendiente. Registre el cobro en el diario de cobros y liquídelo contra la factura para que ambos movimientos queden cerrados."';
    ApplyCustomerPaymentHintTxt: Label 'In the journal line use Document Type Payment, Account Type Customer and the customer number. Then choose Apply Entries, select the invoice and choose Set Applies-to ID before you post.', Comment = 'ESP="En la línea del diario use Tipo documento Pago, Tipo mov. Cliente y el número de cliente. Después elija Liquidar movs., seleccione la factura y pulse Marcar id. de liquidación antes de registrar."';
    PostAppliedCreditMemoTxt: Label 'A customer returns part of an invoice. Post a sales credit memo and apply it to the posted invoice, so that the credit memo entry is closed. If your country version asks for it, also write the invoice in Corrected Invoice No.', Comment = 'ESP="Un cliente devuelve parte de una factura. Registre un abono de venta y liquídelo contra la factura registrada, de modo que el movimiento del abono quede cerrado. Si su versión local lo pide, indique también la factura en Nº factura corregida."';
    PostAppliedCreditMemoHintTxt: Label 'On the sales credit memo choose Apply Entries, select the invoice and choose Set Applies-to ID, and then post it.', Comment = 'ESP="En el abono de venta elija Liquidar movs., seleccione la factura y pulse Marcar id. de liquidación, y después regístrelo."';
    CancelPostedInvoiceTxt: Label 'An invoice was posted by mistake and the customer has not paid it. Cancel it so that Business Central posts the corrective credit memo for you. The practice page only shows invoices that are still open.', Comment = 'ESP="Se registró una factura por error y el cliente no la ha pagado. Cancélela para que Business Central registre por usted el abono corrector. La página de práctica solo muestra las facturas que siguen pendientes."';
    CancelPostedInvoiceHintTxt: Label 'Open the posted sales invoice, choose the arrow next to Correct and then Cancel.', Comment = 'ESP="Abra la factura de venta registrada, elija la flecha junto a Corregir y después Cancelar."';
    SetUpGenPostingTxt: Label 'Your company starts selling a new kind of product. Create a general product posting group and its general posting setup with the sales, purchase and cost of goods sold accounts.', Comment = 'ESP="Su empresa empieza a vender un nuevo tipo de producto. Cree un grupo contable de producto y su configuración contable con las cuentas de ventas, de compras y de variación de existencias."';
    SetUpGenPostingHintTxt: Label 'Create the group, keep it selected and choose Setup to add a line with your general business posting group and the accounts. The second practice link opens the General Posting Setup page.', Comment = 'ESP="Cree el grupo, déjelo seleccionado y elija Configur. para añadir una línea con su grupo contable de negocio y las cuentas. El segundo enlace de práctica abre la configuración de grupos contables."';
    SetUpCustomerPostingGroupTxt: Label 'Create a customer posting group with its receivables account, and assign it to a customer.', Comment = 'ESP="Cree un grupo contable de cliente con su cuenta de clientes y asígnelo a un cliente."';
    SetUpCustomerPostingGroupHintTxt: Label 'Fill in the receivables account of the new group, then open a customer from the second practice link and change its customer posting group on the Invoicing FastTab.', Comment = 'ESP="Rellene la cuenta de clientes del grupo nuevo y después abra un cliente desde el segundo enlace de práctica y cambie su grupo registro cliente en la ficha desplegable Facturación."';
    SetUpVATPostingTxt: Label 'Add a new VAT posting setup combination with a VAT percentage, a sales VAT account and a purchase VAT account. Use a VAT product posting group that has no line yet for your business group, or create one first with the second practice link.', Comment = 'ESP="Añada una nueva combinación de configuración de IVA con un porcentaje de IVA, una cuenta de IVA por pagar y una cuenta de IVA acreditable. Use un grupo de IVA de producto que aún no tenga línea para su grupo de negocio, o cree uno antes con el segundo enlace de práctica."';
    SetUpVATPostingHintTxt: Label 'Choose New, pick a business and a product posting group without a line yet, and fill in the VAT percentage and the sales and purchase VAT accounts.', Comment = 'ESP="Elija Nuevo, seleccione un grupo de negocio y uno de producto que aún no tengan línea, y rellene el porcentaje de IVA y las cuentas de IVA por pagar y acreditable."';
    CloseFiscalYearTxt: Label 'Close the oldest open fiscal year in the accounting periods, so that nobody can change its periods any more.', Comment = 'ESP="Cierre el ejercicio contable abierto más antiguo en los periodos contables, para que nadie pueda modificar ya sus periodos."';
    CloseFiscalYearHintTxt: Label 'On the Accounting Periods page choose Close Year. If there is no next fiscal year yet, create it first with Create Year.', Comment = 'ESP="En la página Periodos contables elija Fijar cierre. Si aún no existe el ejercicio siguiente, créelo antes con Crear ejercicio."';
    CloseIncomeStatementTxt: Label 'Transfer the result of a closed fiscal year to the balance sheet with the Close Income Statement batch job. If it leaves lines in the general journal, post them.', Comment = 'ESP="Traspase el resultado de un ejercicio cerrado al balance con el proceso Cerrar balance de ingresos. Si deja líneas en el diario general, regístrelas."';
    CloseIncomeStatementHintTxt: Label 'Run the batch job from its link on the practice step. Choose a general journal batch without a balancing account, a document number and the retained earnings account of your chart of accounts. With an additional reporting currency the entries are posted directly.', Comment = 'ESP="Ejecute el proceso desde su enlace en el paso de práctica. Elija una sección de diario sin contrapartida, un número de documento y la cuenta de resultados de su plan de cuentas. Con divisa adicional de informe, los movimientos se registran directamente."';
    BankReconciliationUrlTxt: Label 'https://learn.microsoft.com/training/modules/bank-reconciliation-dynamics-365-business-central/', Locked = true;
    DimensionsUrlTxt: Label 'https://learn.microsoft.com/training/modules/dimensions-dynamics-365-business-central/', Locked = true;
    VATSettlementUrlTxt: Label 'https://learn.microsoft.com/training/modules/settlements-dynamics-365-business-central/', Locked = true;
    ReceiveInTwoPartsTxt: Label 'A delivery arrives incomplete. Receive part of a purchase order, receive the rest later and invoice the same order.', Comment = 'ESP="Una entrega llega incompleta. Reciba parte de un pedido de compra, reciba el resto más tarde y facture el mismo pedido."';
    ReceiveInTwoPartsHintTxt: Label 'On the purchase order set Qty. to Receive below the quantity and post only the receipt. Post the second receipt and then the invoice, with the Vendor Invoice No. filled in.', Comment = 'ESP="En el pedido de compra ponga una Cantidad a recibir menor que la cantidad y registre solo la recepción. Registre la segunda recepción y después la factura, con el Nº factura proveedor relleno."';
    ApplyVendorPaymentTxt: Label 'Pay an open vendor invoice. Post the payment in the payment journal and apply it to the invoice so that both entries are closed.', Comment = 'ESP="Pague una factura de proveedor pendiente. Registre el pago en el diario de pagos y liquídelo contra la factura para que ambos movimientos queden cerrados."';
    ApplyVendorPaymentHintTxt: Label 'In the journal line use Document Type Payment, Account Type Vendor and the vendor number. Then choose Apply Entries, select the invoice and choose Set Applies-to ID before you post.', Comment = 'ESP="En la línea del diario use Tipo documento Pago, Tipo mov. Proveedor y el número de proveedor. Después elija Liquidar movs., seleccione la factura y pulse Marcar id. de liquidación antes de registrar."';
    ReconcileBankAccountTxt: Label 'Reconcile a bank account: enter the statement date and ending balance, match at least one statement line with a bank ledger entry and post the reconciliation.', Comment = 'ESP="Concilie una cuenta bancaria: indique la fecha y el saldo final del extracto, relacione al menos una línea del extracto con un movimiento de banco y registre la conciliación."';
    ReconcileBankAccountHintTxt: Label 'On the Bank Account Reconciliations page choose New, pick the bank account, choose Suggest Lines, match the lines until the difference is zero and choose Post.', Comment = 'ESP="En la página Conciliaciones bancarias elija Nuevo, seleccione el banco, elija Proponer líneas, relacione las líneas hasta que la diferencia sea cero y elija Registrar."';
    MakeDimensionMandatoryTxt: Label 'No sale to a customer may be posted without a dimension value. Set a default dimension with mandatory value on the customer, and post a sales invoice to that customer.', Comment = 'ESP="Ninguna venta a un cliente puede registrarse sin un valor de dimensión. Configure en el cliente una dimensión predeterminada con valor obligatorio y registre una factura de venta a ese cliente."';
    MakeDimensionMandatoryHintTxt: Label 'On the customer card choose Dimensions, add a line with Value Posting set to Code Mandatory, and then fill in the dimension value on the sales invoice before you post it.', Comment = 'ESP="En la ficha del cliente elija Dimensiones, añada una línea con Registro valor en Código obligatorio y rellene el valor de la dimensión en la factura de venta antes de registrarla."';
    PostVATSettlementTxt: Label 'The VAT period is over. Calculate and post the VAT settlement, so that the open VAT entries are closed against the settlement account.', Comment = 'ESP="Ha terminado el periodo de IVA. Calcule y registre la liquidación de IVA para que los movimientos de IVA pendientes se cierren contra la cuenta de liquidación."';
    PostVATSettlementHintTxt: Label 'Run the batch job from its link on the practice step. Fill in the dates, the document number and the settlement account, and turn on Post. Without Post it only prints a test report.', Comment = 'ESP="Ejecute el proceso desde su enlace en el paso de práctica. Rellene las fechas, el número de documento y la cuenta de liquidación, y active Registrar. Sin Registrar solo imprime un informe de prueba."';
    /// <summary>
    /// Returns the default settings of an exercise: its belt, its position in the training path, the points, the page where
    /// it is done and the Microsoft Learn lesson.
    /// </summary>
    procedure GetDefaults(Exercise: Enum "DOJ Exercise"; var Belt: Enum "DOJ Belt"; var Points: Integer; var PracticePageId: Integer; var LearnUrl: Text[250])
    begin
        case Exercise of Exercise::"Create Customer": SetDefaults(Belt::White, Page::"Customer List", TradeMasterDataUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Create Item": SetDefaults(Belt::White, Page::"Item List", TradeMasterDataUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Create Vendor": SetDefaults(Belt::White, Page::"Vendor List", TradeMasterDataUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Post Sales Invoice": SetDefaults(Belt::Yellow, Page::"Sales Invoice List", ShipInvoiceUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Post Purchase Invoice": SetDefaults(Belt::Yellow, Page::"Purchase Invoices", ReceiveInvoiceUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Ship and Invoice Order": SetDefaults(Belt::Yellow, Page::"Sales Order List", ShipInvoiceUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Receive Order in Two Parts": SetDefaults(Belt::Yellow, Page::"Purchase Order List", ReceiveInvoiceUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Apply Customer Payment": SetDefaults(Belt::Orange, Page::"Cash Receipt Journal", EnterPaymentsUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Post Applied Credit Memo": SetDefaults(Belt::Orange, Page::"Sales Credit Memos", EnterPaymentsUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Cancel Posted Invoice": SetDefaults(Belt::Orange, Page::"Posted Sales Invoices", ShipInvoiceUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Apply Vendor Payment": SetDefaults(Belt::Orange, Page::"Payment Journal", EnterPaymentsUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Reconcile Bank Account": SetDefaults(Belt::Orange, Page::"Bank Acc. Reconciliation List", BankReconciliationUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Set Up Gen. Posting": SetDefaults(Belt::Green, Page::"Gen. Product Posting Groups", PostingGroupsUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Set Up Customer Posting Group": SetDefaults(Belt::Green, Page::"Customer Posting Groups", PostingGroupsUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Set Up VAT Posting": SetDefaults(Belt::Green, Page::"VAT Posting Setup", VATSetupUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Make Dimension Mandatory": SetDefaults(Belt::Green, Page::"Customer List", DimensionsUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Close Fiscal Year": SetDefaults(Belt::Black, Page::"Accounting Periods", CloseFiscalYearUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Close Income Statement": SetDefaults(Belt::Black, Page::"General Journal", CloseFiscalYearUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        Exercise::"Post VAT Settlement": SetDefaults(Belt::Black, Page::"VAT Entries", VATSettlementUrlTxt, Belt, Points, PracticePageId, LearnUrl);
        end;
    end;
    /// <summary>
    /// Returns the second page and the batch job or report that some exercises need besides the practice page.
    /// </summary>
    procedure GetExtraPracticeObjects(Exercise: Enum "DOJ Exercise"; var SecondPracticePageId: Integer; var PracticeReportId: Integer)
    begin
        SecondPracticePageId := 0;
        PracticeReportId := 0;
        case Exercise of Exercise::"Set Up Gen. Posting": SecondPracticePageId := Page::"General Posting Setup";
        Exercise::"Set Up Customer Posting Group": SecondPracticePageId := Page::"Customer List";
        Exercise::"Set Up VAT Posting": SecondPracticePageId := Page::"VAT Product Posting Groups";
        Exercise::"Close Income Statement": PracticeReportId := Report::"Close Income Statement";
        Exercise::"Make Dimension Mandatory": SecondPracticePageId := Page::"Sales Invoice List";
        Exercise::"Post VAT Settlement": PracticeReportId := Report::"Calc. and Post VAT Settlement";
        end;
    end;
    /// <summary>
    /// Returns the statement of the exercise: what the user must do in Business Central.
    /// </summary>
    procedure GetStatement(Exercise: Enum "DOJ Exercise"): Text
    begin
        case Exercise of Exercise::"Create Customer": exit(CreateCustomerTxt);
        Exercise::"Create Item": exit(CreateItemTxt);
        Exercise::"Create Vendor": exit(CreateVendorTxt);
        Exercise::"Post Sales Invoice": exit(PostSalesInvoiceTxt);
        Exercise::"Post Purchase Invoice": exit(PostPurchaseInvoiceTxt);
        Exercise::"Ship and Invoice Order": exit(ShipAndInvoiceOrderTxt);
        Exercise::"Apply Customer Payment": exit(ApplyCustomerPaymentTxt);
        Exercise::"Post Applied Credit Memo": exit(PostAppliedCreditMemoTxt);
        Exercise::"Cancel Posted Invoice": exit(CancelPostedInvoiceTxt);
        Exercise::"Set Up Gen. Posting": exit(SetUpGenPostingTxt);
        Exercise::"Set Up Customer Posting Group": exit(SetUpCustomerPostingGroupTxt);
        Exercise::"Set Up VAT Posting": exit(SetUpVATPostingTxt);
        Exercise::"Close Fiscal Year": exit(CloseFiscalYearTxt);
        Exercise::"Close Income Statement": exit(CloseIncomeStatementTxt);
        Exercise::"Receive Order in Two Parts": exit(ReceiveInTwoPartsTxt);
        Exercise::"Apply Vendor Payment": exit(ApplyVendorPaymentTxt);
        Exercise::"Reconcile Bank Account": exit(ReconcileBankAccountTxt);
        Exercise::"Make Dimension Mandatory": exit(MakeDimensionMandatoryTxt);
        Exercise::"Post VAT Settlement": exit(PostVATSettlementTxt);
        end;
    end;
    /// <summary>
    /// Returns the hint of the exercise: where to click in Business Central.
    /// </summary>
    procedure GetHint(Exercise: Enum "DOJ Exercise"): Text
    begin
        case Exercise of Exercise::"Create Customer": exit(CreateCustomerHintTxt);
        Exercise::"Create Item": exit(CreateItemHintTxt);
        Exercise::"Create Vendor": exit(CreateVendorHintTxt);
        Exercise::"Post Sales Invoice": exit(PostSalesInvoiceHintTxt);
        Exercise::"Post Purchase Invoice": exit(PostPurchaseInvoiceHintTxt);
        Exercise::"Ship and Invoice Order": exit(ShipAndInvoiceOrderHintTxt);
        Exercise::"Apply Customer Payment": exit(ApplyCustomerPaymentHintTxt);
        Exercise::"Post Applied Credit Memo": exit(PostAppliedCreditMemoHintTxt);
        Exercise::"Cancel Posted Invoice": exit(CancelPostedInvoiceHintTxt);
        Exercise::"Set Up Gen. Posting": exit(SetUpGenPostingHintTxt);
        Exercise::"Set Up Customer Posting Group": exit(SetUpCustomerPostingGroupHintTxt);
        Exercise::"Set Up VAT Posting": exit(SetUpVATPostingHintTxt);
        Exercise::"Close Fiscal Year": exit(CloseFiscalYearHintTxt);
        Exercise::"Close Income Statement": exit(CloseIncomeStatementHintTxt);
        Exercise::"Receive Order in Two Parts": exit(ReceiveInTwoPartsHintTxt);
        Exercise::"Apply Vendor Payment": exit(ApplyVendorPaymentHintTxt);
        Exercise::"Reconcile Bank Account": exit(ReconcileBankAccountHintTxt);
        Exercise::"Make Dimension Mandatory": exit(MakeDimensionMandatoryHintTxt);
        Exercise::"Post VAT Settlement": exit(PostVATSettlementHintTxt);
        end;
    end;
    /// <summary>
    /// Returns the points of an exercise of the belt: 10 for white, 20 for yellow and so on up to 50 for black.
    /// </summary>
    procedure GetBeltPoints(Belt: Enum "DOJ Belt"): Integer
    begin
        exit((Belt.AsInteger() + 1) * 10);
    end;
    local procedure SetDefaults(DefaultBelt: Enum "DOJ Belt"; DefaultPageId: Integer; DefaultUrl: Text[250]; var Belt: Enum "DOJ Belt"; var Points: Integer; var PracticePageId: Integer; var LearnUrl: Text[250])
    begin
        Belt := DefaultBelt;
        Points := GetBeltPoints(DefaultBelt);
        PracticePageId := DefaultPageId;
        LearnUrl := DefaultUrl;
    end;
}
