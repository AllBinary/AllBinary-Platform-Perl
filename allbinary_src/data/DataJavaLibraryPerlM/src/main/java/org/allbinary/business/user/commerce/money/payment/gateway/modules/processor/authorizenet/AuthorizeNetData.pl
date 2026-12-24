#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $X_LOGIN = "x_login";
our $X_TRAN_KEY = "x_tran_key";
our $X_VERSION = "x_version";
our $X_TEST_REQUEST = "x_test_request";
our $X_RELAY_RESPONSE = "x_relay_response";
our $X_DUPLICATE_WINDOW = "x_duplicate_window";
our $X_FIRST_NAME = "x_first_name";
our $X_LAST_NAME = "x_last_name";
our $X_COMPANY = "x_company";
our $X_ADDRESS = "x_address";
our $X_CITY = "x_city";
our $X_STATE = "x_state";
our $X_ZIP = "x_zip";
our $X_COUNTRY = "x_country";
our $X_PHONE = "x_phone";
our $X_FAX = "x_fax";
our $X_CUST_ID = "x_cust_id";
our $X_CUSTOMER_IP = "x_customer_ip";
our $X_CUSTOMER_TAX_ID = "x_customer_tax_id";
our $X_EMAIL_CUSTOMER = "x_email_customer";
our $X_EMAIL = "x_email";
our $X_EMAIL_MERCHANT = "x_email_merchant";
our $X_INVOICE_NUM = "x_invoice_num";
our $X_DESCRIPTION = "x_description";
our $X_SHIP_TO_FIRST_NAME = "x_ship_to_first_name";
our $X_SHIP_TO_LAST_NAME = "x_ship_to_last_name";
our $X_SHIP_TO_COMPANY = "x_ship_to_company";
our $X_SHIP_TO_ADDRESS = "x_ship_to_address";
our $X_SHIP_TO_CITY = "x_ship_to_city";
our $X_SHIP_TO_STATE = "x_ship_to_state";
our $X_SHIP_TO_ZIP = "x_ship_to_zip";
our $X_SHIP_TO_COUNTRY = "x_ship_to_country";
our $X_AMOUNT = "x_amount";
our $X_CURRENCY_CODE = "x_currency_code";
our $X_METHOD = "x_method";
our $X_TYPE = "x_type";
our $X_RECURRING_BILLING = "x_recurring_billing";
our $X_BANK_ABA_CODE = "x_bank_aba_code";
our $X_BANK_ACCT_NUM = "x_bank_acct_num";
our $X_BANK_ACCT_TYPE = "x_bank_acct_type";
our $X_BANK_NAME = "x_bank_name";
our $X_BANK_ACCT_NAME = "x_bank_acct_name";
our $X_ECHECK_TYPE = "x_echeck_type";
our $X_CARD_NUM = "x_card_num";
our $X_EXP_DATE = "x_exp_date";
our $X_CARD_CODE = "x_card_code";
our $X_TRANS_ID = "x_trans_id";
our $X_AUTH_CODE = "x_auth_code";
our $X_PO_NUM = "x_po_num";
our $X_TAX = "x_tax";
our $X_TAX_EXEMPT = "x_tax_exempt";
our $X_FREIGHT = "x_freight";
our $X_DUTY = "x_duty";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

