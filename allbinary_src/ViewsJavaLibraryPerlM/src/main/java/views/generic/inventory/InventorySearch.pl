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

package views::generic::inventory::InventorySearch;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','views::admin::inventory::listings::InventoryViewSearchInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{searchRequest} = undef unless exists $self->{searchRequest};
}


sub new {
    my ($class, $searchRequest) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        # super(...) made $self above
        $self->{searchRequest} = $searchRequest;
    return $self;
}


# throws Exception
sub searchSingleStaticPage {
    my ($self) = @_;
        try {
            my $storeFront = $self->{searchRequest}->getStoreFront();
            my $searchParams = $self->{searchRequest}->getParams();
            my $columnValueHashMap = $searchParams->get();
            my $file = ($java::lang::Object::jloaded{'org::allbinary::data::tables::staticpages::StaticPagesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::staticpages::StaticPagesEntity'))->new()->getFile($storeFront->getName(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new("-", ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->all($columnValueHashMap->get($self->{basicItemData}->{KEYWORDS})));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($file)) {
                return undef;
            } else {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append($storeFront->getCurrentHostName());
                $stringBuffer->append($storeFront->getCurrentHostNamePath());
                $stringBuffer->append($storeFront->getStaticPath());
                $stringBuffer->append($file);
                $stringBuffer->append($self->{searchRequest}->getParams()->getEndPage());
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance()->{DEFAULT});
                my $filePath = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}, "%20")->all(java::lang::Object::jstring($stringBuffer));
                return $filePath;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "searchSingleStaticPage", $e);
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "Failed retrieve Single Product Page Static");
            } else { die $jexception; }}
}


# throws Exception
sub searchSingleDynamicPage {
    my ($self) = @_;
        try {
            my $str = $self->search();
            return $str->[int($self->{searchRequest}->getParams()->getStartPageInt() // java::lang::Object::jnpe())];
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "searchSingleDynamicPage", $e);
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "Failed retrieve Single Product Page Dynamically");
            } else { die $jexception; }}
}


# throws Exception
sub search {
    my ($self) = @_;
        my $abeClientInformation = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
        my $inventorySearchUtil = 'views::generic::inventory::InventorySearchUtil'->getInstance();
        my $vector = $inventorySearchUtil->getBasicItemIdColumn($self->{searchRequest});
        return $inventorySearchUtil->search($abeClientInformation, $self->{searchRequest}, $vector);
}


# throws Exception
sub getProduct {
    my ($self, $product) = @_;
        my $abeClientInformation = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
        return 'views::generic::inventory::InventorySearchProductUtil'->getInstance()->getProduct($abeClientInformation, $self->{searchRequest}, $product);
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::data::tables::staticpages::StaticPagesEntity ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::search::SearchParams ();
# lazy: use org::allbinary::logic::control::search::SearchRequest ();
# lazy: use org::allbinary::logic::io::InputOutputTypeData ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
use views::admin::inventory::listings::InventoryViewSearchInterface ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::generic::inventory::InventorySearchUtil ();
use views::generic::inventory::InventorySearchProductUtil ();

1;

