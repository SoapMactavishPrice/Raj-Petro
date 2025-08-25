public with sharing class IntegrationRequestBuilder {

    public class SORequest{
        public String SFDC_ID;	//
        public String L2;
        public String SALES_EXECUTIVE;
        public String DOC_NUM;	//
        public String CUSTOMER_NO;	//0005002762
        public String SALES_ORG;	//1000
        public String SALES_DOC_TYPE;	//ZDCO
        public String DISTR_CHANN;	//10
        public String DIVISION;	//29
        public String CUST_PURC_NO;	//.
        public String PMNTRMS;	//
        public String INCOTERMS1;	//
        public String INCOTERMS2;	//
        public String ORD_REASON;	//
        public String SALES_OFF;	//
        public String SALES_GRP;	//
        public String VALID_FROM;	//
        public String VALID_TO;	//
        public String PO_DATE;	//
        public String DOCUMENT_CURRENCY;	//
        public Decimal EXCHG_RATE;
        public String REQD_DEL_DATE;	//
        public String PORT_DICRG;
        public String PORT_DEST;
        public String PKT_TYPE;
        public String PALLET;
        public String CUST_BANK;
        public String PLANT_BANK;
        public String DOC_SENT;
        public String MESSAGE;	//
        public String USER_ID;
        public String CREATED_ON;
        public String MODIFY_ON;
        public String INDICATOR;
        public String BILLING_BLOCK;
        public String DELIVERY_BLOCK;
        public List<cls_ITEMS> ITEMS;
        public List<cls_HEADERTEXT> HEADERTEXT;
        public List<cls_CHECK_LIST> CHECK_LIST;
        public List<cls_PARTNER_LIST> PARTNERLIST;

        public String SHIP_TO_PARTY;
        public String ORDER_DATE;
        public String CUSTOMER_GROUP;
        public String SALES_DISTRICT;
        public String COUNTRY;
        public String BILL_TO_PARTY;
        public String CREATED_BY;
        public String OVER_STATUS;
        public String REJ_STATUS;
        public String DEL_STATUS;
        public String O_DEL_STAS;
        public String CR_STATUS;
        public String O_BLKD_STAS;
        public String USER_STATUS;
        Public string SALE_DATE_A;
        Public string CRCO_DATE;
        Public string APPL_DATE;
        Public string APPL_STA;
    }

    public class cls_ITEMS {
        public String CUST_ETD;
        public String SFDC_LINE_ITEM_ID;
        public String FREE_ITEM;
        public String DOC_NUM;	//
        public String  ITEM_NUM;	//10
        public Decimal NET_VALUE;	//10
        public String MATERIAL;	//000000000400012317
        public String PLANT;	//9002
        public String STORAGE_LOC;	//
        public Decimal QTY;	//36
        public String UOM;	//KG
        public String WBS_ELEM;	//
        public String CUST_PURC_NO;	//.
        public Decimal PRICE;	//0
        public String UNLMT_TOL;	//0
        public String SHIP_POINT;	//0
        public String ROUTE;	//0
        public String MAT_FRT_GRP;	//0
        public Decimal OVER_DEL_TOL;	//0
        public Decimal UNDER_DEL_TOL;	//0
        public Decimal GROSS_WT;	//0
        public Decimal NET_WT;	//0
        public String REASON_REJ;	//0
        public String ITM_DESC;	//0
        public String ITEM_CATEG;	//0
        public String PRICE_LIST;	//0
        public String SALES_UOM;	//0
        public List<cls_ITEM_CONDITION> ITEM_CONDITION;
        public List<cls_ITEM_TEXT> ITEM_TEXT;
        public List<cls_SCHED_LINES> SCHED_LINES;

        public String CUSTOMER_MATERIAL_NUMBER;	//0
        public String ROUTE_LABEL_NAME;	//0
        public String SCHEDULE_DATE;
        public String FIRST_DATE;
    }

    public class cls_ITEM_CONDITION {
        public String SFDC_LINE_ITEM_ID;
        public String SFDC_LINE_ITEM_CONDITION_ID;
        public String DOC_NUM;	//0013000321
        public String ITEM_NUM;	//10
        public String COND_NUM;	//10
        public Decimal STEP_NUM;	//10
        public String COND_TYPE;	//ZINP
        public String COND_CURRENCY;	//ZINP
        public String COND_UNIT;	//ZINP
        public Decimal COND_VALUE;
        public String CAL_TYPE;	//37800
        public Decimal RATE;	//37800
        public Decimal Amount=0;	//37800
    }

    public class cls_SCHED_LINES {
        public String SF_SchduleLineId;
        public String SFDC_LINE_ITEM_ID;
        public String ITEM_NO;
        public String DELIVERY_DATE;
        public Decimal ORD_QTY;	//0013000321
        public Decimal confirm_QTY;	//0013000321
        public Decimal CONF_QTY;
    }

    public class cls_HEADERTEXT {
        public String TEXT_ID;
        public String LANGU;
        public String TEXT_LINE;	//0013000321
    }

    public class cls_ITEM_TEXT {
        public String TEXT_ID;
        public String LANGU;
        public String TEXT_LINE;	//0013000321
    }

    public class cls_CHECK_LIST {
        public String ZTYPE;
        public Integer ZNUMBER;
        public String ZCHK_LIST;	//0013000321
    }

    public class cls_PARTNER_LIST {
        public String PARTNER_FUNCTION;
        public String PARTNER_CODE;
        public String PARTNER_NAME;	//0013000321
    }

    public static SORequest SOparse(String json){
        return (SORequest) System.JSON.deserialize(json, SORequest.class);
    }

    public class SOResponse {
        public String SFDC_ID;
        public String SALE_ORDER_NO;
        public String MSG_TYPE;
        public String MESSAGE;
        public List<cls_ITEMS> ITEMS;
    }

    public class DeliveryOrderRequest{
        public List<cls_data> data;
    }

    public class cls_data {
        public String SFDC_ORDER_ID;
        public String SFDC_DO_ID;
        public String SFDC_LINE_ITEM_ID;
        public String SALES_ORDER;	//0013003124
        public String DEL_NO;	//0110001377
        public String DEL_DATE;	//2021-03-23
        public String CUST_NO;	//0005001139
        public Integer ITEM_NO;	//900001
        public String MATERIAL;	//000000000400000685
        public Decimal DEL_QTY;	//4
        public Decimal PICKED_QTY;	//4
        public String SHIPPING_POINT;	//1000
        public String UNIT;	//L
        public String DESCRIPTION;	//BS 148-20G210LT HDPE CT
        public String BATCH;	//1000160001
        public String PLANT;	//1000
        public String STORAGE_LOC;	//1015
        public String MOVEMENT_TYPE;	//601
        public String INCO_TERMS;	//ZTB
        
        public String OVER_STATUS;
        public String REJ_STATUS;
        public String DEL_STATUS;
        public String O_DEL_STAS;
        public String CR_STATUS;
        public String O_BLKD_STAS;
        public String USER_STATUS;
    }

    public static DeliveryOrderRequest doparse(String json){
        return (DeliveryOrderRequest) System.JSON.deserialize(json, DeliveryOrderRequest.class);
    }

    public static List<SOResponse> SOResponseParse(String json) {
        return (List<SOResponse>) System.JSON.deserialize(json, List<SOResponse>.class);
    }

    public class RateJson {
        public String FROM_CURRENCY;
        public String TO_CURRENCY;
        public String VALID_FROM;
        public String RATE;
    }

    public static List<RateJson> parse(String json) {
        return (List<RateJson>) System.JSON.deserialize(json, List<RateJson>.class);
    }

    public class CreditRequest {
        public Decimal CREDIT_LIMIT;
        public String CREDIT_ACCOUNT;
        public Decimal CREDIT_LIMIT_USED;
        public Decimal CREDIT_EXPOSURE;
        public String RISK_CATEGORY;
        public String APPROVAL;
    }

    public static List<CreditRequest> CreditRequestparse(String json) {
        return (List<CreditRequest>) System.JSON.deserialize(json, List<CreditRequest>.class);
    }

    public class CreditLimitExposure {
        public String CUSTOMER;
        public String CREDIT_CONTROL_AREA;
        public String CURRENCY_v1;
        public Decimal CREDIT_LIMIT;
        public Decimal SALES_VALUE;
        public Decimal TOTAL_RECEIVABLES;
        public String NAME_1;
        public String CUSTOMER_NAME;
        public String CITY;
        public Decimal CREDIT_EXPOSURE;
        public Decimal CREDIT_LIMIT_USED;
    }

    public static List<CreditLimitExposure> CreditLimitExposureRequestparse(String json) {
        return (List<CreditLimitExposure>) System.JSON.deserialize(json, List<CreditLimitExposure>.class);
    }

    public class CreditRelease {
        public String SALE_ORDER_NO;
        public String MSG_TYPE;
        public String MESSAGE;
    }

    public static CreditRelease CreditReleaseRequestparse(String json) {
        return (CreditRelease) System.JSON.deserialize(json, CreditRelease.class);
    }

    public class GetInvoiceResponse {
        public List<ZDELIVERY> ZDELIVERY;
        public List<ZINVOICE> ZINVOICE;
    }

    public class ZDELIVERY {
        public String DELIVERY;
        public String DEL_ITM_NO;
        public String DEL_DATE;
        public String MATERIAL;
        public String MAT_DESC;
        public String DEL_QTY;
        public String SAL_UOM;
        public String ITM_CAT;
        public String PLANT;
        public String SO_NO;
        public String SO_ITM_NO;
        public String DEL_BATCH;
    }

    public class ZINVOICE {
        public String INVOICE;
        public String ITM_NO;
        public String DEL_NO;
        public String LINE_ITM_NO;
        public String INV_MATERIAL;
        public String INV_MAT_DESC;
        public String QTY;
        public String SALES_UOM;
        public String ITM_CAT;
        public String PLANT;
        public String SO_NO;
        public String SO_ITM_NO;
        public String BATCH;
    }
    public static List<GetInvoiceResponse> GetInvoiceResponseParse(String json) {
        return (List<GetInvoiceResponse>) System.JSON.deserialize(json, List<GetInvoiceResponse>.class);
    }

}