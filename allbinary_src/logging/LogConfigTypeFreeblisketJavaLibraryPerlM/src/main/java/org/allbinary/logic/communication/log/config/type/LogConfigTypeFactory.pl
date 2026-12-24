# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NO_DESCRIPTION} = "No Description";
    $self->{AUTHENTICATION} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Authentication", $self->{NO_DESCRIPTION});
    $self->{AUTHENTICATIONERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Authentication Error", $self->{NO_DESCRIPTION});
    $self->{CATEGORY} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Category", $self->{NO_DESCRIPTION});
    $self->{CATEGORYERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Category Error", $self->{NO_DESCRIPTION});
    $self->{CRYPT} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Crypt", $self->{NO_DESCRIPTION});
    $self->{CRYPTERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Crypt Error", $self->{NO_DESCRIPTION});
    $self->{EMAILLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Email", $self->{NO_DESCRIPTION});
    $self->{EMAILLOGGINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Email Error", $self->{NO_DESCRIPTION});
    $self->{ENTITYFACTORYERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Entity Factory Error", $self->{NO_DESCRIPTION});
    $self->{NETBEANS_MODULE} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("NetBeans Module", $self->{NO_DESCRIPTION});
    $self->{NETBEANS_MODULE_ERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("NetBeans Module Error", $self->{NO_DESCRIPTION});
    $self->{FACTORYERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("General Factory Error", $self->{NO_DESCRIPTION});
    $self->{FILE} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("File", $self->{NO_DESCRIPTION});
    $self->{FILEERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("File Error", $self->{NO_DESCRIPTION});
    $self->{HTTP} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("HTTP", $self->{NO_DESCRIPTION});
    $self->{HTTPERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("HTTP Error", $self->{NO_DESCRIPTION});
    $self->{HTTPREQUEST} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Http Request", $self->{NO_DESCRIPTION});
    $self->{HTTPREQUESTERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Http Request Error", $self->{NO_DESCRIPTION});
    $self->{IDLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("ID Logging", $self->{NO_DESCRIPTION});
    $self->{JSPEXTRAOUTPUT} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("JSP Extra Output", $self->{NO_DESCRIPTION});
    $self->{JSPTAGEXTRAOUTPUT} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("JSP Tag Extra Output", $self->{NO_DESCRIPTION});
    $self->{JSPTAG} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("JSP Tag", $self->{NO_DESCRIPTION});
    $self->{JSPTAGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("JSP Tag Error", $self->{NO_DESCRIPTION});
    $self->{LICENSING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Licensing", $self->{NO_DESCRIPTION});
    $self->{LICENSINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Licensing Error", $self->{NO_DESCRIPTION});
    $self->{LOADER} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Loader", $self->{NO_DESCRIPTION});
    $self->{LOADERERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Loader Error", $self->{NO_DESCRIPTION});
    $self->{OS} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("OS", $self->{NO_DESCRIPTION});
    $self->{OSERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("OS Error", $self->{NO_DESCRIPTION});
    $self->{PAYMENT} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Payment", $self->{NO_DESCRIPTION});
    $self->{PAYMENTERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Payment Error", $self->{NO_DESCRIPTION});
    $self->{PRELOADER} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("PreLoader", $self->{NO_DESCRIPTION});
    $self->{PRELOADERERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("PreLoader Error", $self->{NO_DESCRIPTION});
    $self->{PRODUCTSEARCHLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Product Search Logging", $self->{NO_DESCRIPTION});
    $self->{PRODUCTSEARCHLOGGINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Product Search Logging Error", $self->{NO_DESCRIPTION});
    $self->{SERVLET} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Servlet", $self->{NO_DESCRIPTION});
    $self->{SERVLETERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Servlet Error", $self->{NO_DESCRIPTION});
    $self->{SHIPPINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Shipping Error", $self->{NO_DESCRIPTION});
    $self->{SQLLOGGINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("SQL Error", $self->{NO_DESCRIPTION});
    $self->{SQLLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("SQL Logging", $self->{NO_DESCRIPTION});
    $self->{SQLTAGS} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("SQL Tag Logging", $self->{NO_DESCRIPTION});
    $self->{SQLTAGSERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("SQL Tag Error", $self->{NO_DESCRIPTION});
    $self->{STYLE} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Style", $self->{NO_DESCRIPTION});
    $self->{STYLEERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Style Error", $self->{NO_DESCRIPTION});
    $self->{TAGHELPER} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Tag Helper", $self->{NO_DESCRIPTION});
    $self->{TAGHELPERERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Tag Helper Error", $self->{NO_DESCRIPTION});
    $self->{TAGHELPERFACTORY} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Tag Helper Factory", $self->{NO_DESCRIPTION});
    $self->{TAGHELPERFACTORYERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Tag Helper Factory Error", $self->{NO_DESCRIPTION});
    $self->{TAX} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Tax", $self->{NO_DESCRIPTION});
    $self->{TAXERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Tax Error", $self->{NO_DESCRIPTION});
    $self->{VALIDATION} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Validation", $self->{NO_DESCRIPTION});
    $self->{VALIDATIONERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Validation Error", $self->{NO_DESCRIPTION});
    $self->{VIEW} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("View", $self->{NO_DESCRIPTION});
    $self->{VIEWERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("View Error", $self->{NO_DESCRIPTION});
    $self->{VIEWFACTORYERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("View Factory Error", $self->{NO_DESCRIPTION});
    $self->{WORKFLOW} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Workflow", $self->{NO_DESCRIPTION});
    $self->{WORKFLOWERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Workflow Error", $self->{NO_DESCRIPTION});
    $self->{XMLLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("XML Logging", $self->{NO_DESCRIPTION});
    $self->{XMLLOGGINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("XML Logging Error", $self->{NO_DESCRIPTION});
    $self->{XSLLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("XSL Logging", $self->{NO_DESCRIPTION});
    $self->{XSLLOGGINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("XSL Logging Error", $self->{NO_DESCRIPTION});
    $self->{REPLACE} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Replace", $self->{NO_DESCRIPTION});
    $self->{REPLACE_INFO} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Replace Info", $self->{NO_DESCRIPTION});
    $self->{REPLACEERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Replace Error", $self->{NO_DESCRIPTION});
    $self->{SQLLOGGINGPOOL} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("SQL Pool", $self->{NO_DESCRIPTION});
    $self->{SQLLOGGINGPOOLERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("SQL Pool Error", $self->{NO_DESCRIPTION});
    $self->{STATICPAGEGENERATIONLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Static Page Generation Logging", $self->{NO_DESCRIPTION});
    $self->{STATICPAGEGENERATIONLOGGINGERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Static Page Generation Logging Error", $self->{NO_DESCRIPTION});
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("FreeBlisket", $self, ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{CONSTRUCTOR});
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigType ();

1;

