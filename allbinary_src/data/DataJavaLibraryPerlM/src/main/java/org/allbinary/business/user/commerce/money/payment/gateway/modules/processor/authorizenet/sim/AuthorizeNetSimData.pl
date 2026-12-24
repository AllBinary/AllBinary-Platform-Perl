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

package org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $X_FP_HASH = "x_fp_hash";
our $X_FP_SEQUENCE = "x_fp_sequence";
our $X_FP_TIMESTAMP = "x_fp_timestamp";
our $X_SHOW_FORM = "x_show_form";
our $X_HEADER_HTML_PAYMENT_FORM = "x_header_html_payment_form";
our $X_FOOTER_HTML_PAYMENT_FORM = "x_footer_html_payment_form";
our $X_HEADER_HTML_RECEIPT = "x_header_html_receipt";
our $X_FOOTER_HTML_RECEIPT = "x_footer_html_receipt";
our $X_RECEIPT_LINK_TEXT = "x_receipt_link_text";
our $X_RECEIPT_LINK_URL = "x_receipt_link_url";
our $X_LOGO_URL = "x_logo_url";
our $X_BACKGROUND_URL = "x_background_url";
our $X_COLOR_BACKGROUND = "x_color_background";
our $X_COLOR_LINK = "x_color_link";
our $X_COLOR_TEXT = "x_color_text";
our $X_RELAY_URL = "x_relay_url";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

