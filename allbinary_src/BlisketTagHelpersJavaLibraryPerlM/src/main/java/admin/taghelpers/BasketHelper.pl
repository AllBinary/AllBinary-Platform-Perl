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

package admin::taghelpers::BasketHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
    $self->{pageContext} = undef unless exists $self->{pageContext};
    $self->{MAX} = 200;
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    @{$java::lang::Object::jpre{$class}}{'MAX'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{propertiesHashMap} = $hashMap;
        $self->{pageContext} = $pageContext;
        my $storeName = $self->{propertiesHashMap}->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        if (defined($storeName)) {
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
        }
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
    return $self;
}


sub isBasketEmpty {
    my ($self) = @_;
    return $self->SUPER::isBasketEmpty(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isBasketEmpty');
        try {
            my $basket = $self->{weblisketSession}->getOrder()->getBasket();
            if (int($basket->getNumberOfItems() // java::lang::Object::jnpe()) <= 0) {
                return 1;
            } else {
                return 0;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isBasketEmpty()", $e);
            }
            return 1;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::TagHelper ();

1;

