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

package org::allbinary::business::context::modules::storefront::StoreFrontViewFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class, $storeName) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            my $storeFronts = ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance();
            return ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontView'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontView'))->new($storeFronts->getStoreFrontInterface($storeName));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                $logUtil->put($commonStrings->{EXCEPTION}, "StoreFrontFactory", $commonStrings->{GET_INSTANCE}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory ();
# lazy: use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontView ();

1;

