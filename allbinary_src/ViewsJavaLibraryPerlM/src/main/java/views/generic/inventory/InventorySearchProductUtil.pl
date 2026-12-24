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

package views::generic::inventory::InventorySearchProductUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'views::generic::inventory::InventorySearchProductUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{ITEM_NOT_FOUND} = "Item Not Found.";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $views::generic::inventory::InventorySearchProductUtil::instance;
}


# throws Exception
sub getProduct {
    my ($self, $abeClientInformation, $searchRequest, $product) = @_;
        try {
            my $inventoryEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
            my $itemInterface = $inventoryEntityInterface->getItem($product);
            if (defined($itemInterface)) {
                my $viewDocumentInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory'))->getInstance($searchRequest);
                $viewDocumentInterface->getBaseNode()->appendChild(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemView'))->new($itemInterface, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new())->toXmlNode($viewDocumentInterface->getDoc()));
                my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($viewDocumentInterface->getDoc());
                my $outputStr = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::StoreTransformer'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::StoreTransformer'))->new($abeClientInformation, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch'))->new($searchRequest))->translate($success);
                return $outputStr;
            } else {
                return $self->{ITEM_NOT_FOUND};
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "getProduct", $e);
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "Failed to getProduct");
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemView ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::search::SearchRequest ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::StoreTransformer ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformDocumentInterface ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

