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

package org::allbinary::business::context::modules::storefronts::BasicStoreFrontsEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::init::InitSql';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "storefronts";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTable($self->{tableName});
    return $self;
}


# throws Exception
sub getStoreFrontInterface {
    my ($self, $name) = @_;
    return $self->SUPER::getStoreFrontInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getStoreFrontInterface');
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $keysAndValues->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $name);
        my $storeHashMap = $self->SUPER::getRow($keysAndValues);
        if (!defined($storeHashMap)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Such Store: " . ($name // 'null'));
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
            $self->{logUtil}->putF("StoreFront: " . (java::lang::Object::jstring($storeHashMap) // 'null'), $self, "getStore()");
        }
        return ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefronts::BasicStoreFront'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefronts::BasicStoreFront'))->new($storeHashMap);
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::init::InitSql ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::context::modules::storefronts::BasicStoreFront ();

1;

