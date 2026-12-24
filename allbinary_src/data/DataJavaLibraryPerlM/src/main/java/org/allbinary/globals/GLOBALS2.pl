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

package org::allbinary::globals::GLOBALS2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $GETCURRENTLOCATION = "Get Current Location";
our $GETCURRENTHOMELOCATION = "Get Current Home Location";
our $GENERATEALLSTORES = "Generate All Stores";
our $LICENSEAGREEMENT = "License Agreement";
our $CREATEDATABASES = "Create Databases";
our $VIEWNAME = "VIEW_NAME";
our $SETSHIPPINGTYPE = "Set Shipping Type";
our $VIEWSUMMARY = "View Summary";
our $SET = "Set";
our $SELECT = "Select";
our $SELECTNEW = "Select New";
our $SELECTEXISTING = "Select Existing";
our $PROCESS = "Process";
our $LOGINSUCCESS = "Login Successful";
our $LOGINFAILED = "Login Failed";
our $NONE = "None";
our $TOP = "Top";
our $LEFT = "Left";
our $RIGHT = "Right";
our $BACK = "Back";
our $BOTTOM = "Bottom";
our $FRONT = "Front";
our $AUTHORIZE = "Authorize";
our $AUTHORIZEANDEVALBODY = "Authorize AND EVAL BODY";
our $AUTHORIZEANDEVALBODYONERROR = "Authorize AND EVAL BODY On Error";
our $AUTHORIZEORDEREVALBODYONERROR = "Authorize Order Eval On Error";
our $AUTHORIZEFORMEVALBODYONERROR = "Authorize Form Eval On Error";
our $AUTHORIZEORDERANDSKIPBODY = "Authorize Order Skip";
our $AUTHORIZEORDERANDEVALBODY = "Authorize Order Eval";
our $EDITPRICING = "Edit Pricing";
our $UPDATEPRICING = "Update Pricing";
our $SETPAYMENTMETHOD = "Set Payment Method";
our $BACKUP = "Backup";
our $RESTORE = "Restore";
our $SUMMARY = "Summary";
our $DESCRIPTION = "Description";
our $IMG = "img";
our $HREF = "href";
our $KEYWORD = "keyword";
our $TYPE = "TYPE";
our $DATA = "DATA";
our $NUM = "NUM";
our $PRICE = "PRICE";
our $REGISTER = "Register";
our $CHECKOUT = "Checkout";
our $ADMINCOMMAND = "AdminCommand";
our $PROCESSBODYIFNOTAUTHENTICATED = "Not Authenticated";
our $PROCESSBODYIFAUTHENTICATED = "Authenticated";
our $PROCESSTRANSACTION = "Process Transaction";
our $NEWPASSWORD = "New Password";
our $CHANGEPASSWORD = "Change Password";
our $JDBCDRIVER = "Jdbc Driver";
our $WEBAPPPATH = "Webapp Path";
our $AMOUNTVALUE = "Amount Value";
our $GETORDERIDFROMSESSION = "Get Order Id From Session";
our $SETUPPAYMENTMETHODS = "Setup Payment Methods";
our $CANCELSTOREFRONT = "Cancel Store Front";
our $ADJUST = "Adjust";
our $ISASUBSET = "Is a Subset";
our $NOTASUBSET = "Not a Subset";
our $GENERATE = "Generate";
our $VIEW = "View";
our $EDIT = "Edit";
our $NEW = "New";
our $SEARCH = "Search";

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

