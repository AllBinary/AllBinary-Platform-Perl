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

package taghelpers::InventoryHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{response} = undef unless exists $self->{response};
    $self->{request} = undef unless exists $self->{request};
    $self->{streetAddress} = undef unless exists $self->{streetAddress};
    $self->{id} = undef unless exists $self->{id};
    $self->{searchRequest} = undef unless exists $self->{searchRequest};
}


sub new {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{response} = $pageContext->getResponse();
        $self->{request} = $pageContext->getRequest();
        my $storeName = $propertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        my $xslFile = $propertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{TEMPLATEFILENAME});
        if (defined($storeName)) {
            my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
            my $contentType = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::AcceptableResponseGenerator'} // java::lang::Object::jload('org::allbinary::logic::communication::http::AcceptableResponseGenerator'))->getInstance()->get($self->{request});
            my $searchParams = ($java::lang::Object::jloaded{'org::allbinary::logic::control::search::SearchParams'} // java::lang::Object::jload('org::allbinary::logic::control::search::SearchParams'))->new($self->{request});
            $self->{searchRequest} = ($java::lang::Object::jloaded{'org::allbinary::logic::control::search::SearchRequest'} // java::lang::Object::jload('org::allbinary::logic::control::search::SearchRequest'))->new($storeFrontInterface, $searchParams, $xslFile, $contentType, $propertiesHashMap, $pageContext);
        }
        $self->getFormData();
    return $self;
}


sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{id} = $self->{request}->getParameter($self->{basicItemData}->{ID});
}


sub viewSummary {
    my ($self) = @_;
    return $self->SUPER::viewSummary(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::viewSummary');
        try {
            my $inventoryViewSearchInterface = 'views::admin::inventory::listings::InventoryViewFactory'->getInstance($self->{searchRequest});
            my $result = $inventoryViewSearchInterface->getProduct($self->{id});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF("Successfull Inventory View Summary", $self, "viewSummary()");
            }
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to View Summary";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "viewSummary()", $e);
            }
            return ($error // 'null') . "<br>" . "Exception: " . ($e // 'null') . "<br>";
            } else { die $jexception; }}
}


sub search {
    my ($self) = @_;
    return $self->SUPER::search(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::search');
        try {
            my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
            my $keywords = $self->{searchRequest}->getParams()->get()->get($self->{basicItemData}->{KEYWORDS});
            if (!defined($keywords) || ($keywords cmp $stringUtil->{EMPTY_STRING}) == 0) {
                return "Please enter a keyword in the search field above the Search button.";
            }
            my $inventoryViewSearchInterface = 'views::admin::inventory::listings::InventoryViewFactory'->getInstance($self->{searchRequest});
            my $result = $inventoryViewSearchInterface->searchSingleDynamicPage();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF("Successful Inventory Dynamic Search", $self, "searchSingleDynamicPage()");
            }
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to search Inventory by keyword";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "searchSingleDynamicPage()", $e);
            }
            return ($error // 'null') . "<br>" . "Exception: " . ($e // 'null') . "<br>";
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::http::HttpServletResponse ();
# use javax::servlet::jsp::PageContext ();
use admin::taghelpers::TagHelper ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::logic::communication::http::AcceptableResponseGenerator ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::search::SearchParams ();
# lazy: use org::allbinary::logic::control::search::SearchRequest ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
use views::admin::inventory::listings::InventoryViewFactory ();
use views::admin::inventory::listings::InventoryViewSearchInterface ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

