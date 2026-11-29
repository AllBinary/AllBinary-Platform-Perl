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

package views::admin::storefront::statistics::StoreFrontStatisticsComponent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{newStoreFrontInterface} = undef unless exists $self->{newStoreFrontInterface};
    $self->{domNodeInterface} = undef unless exists $self->{domNodeInterface};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{newStoreFrontInterface} = 'org::allbinary::business::context::modules::storefront::StoreFrontFactory'->getInstance($transformInfoInterface->getStoreName());
        $self->{domNodeInterface} = 'org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView'->new('org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics'->new($self->{newStoreFrontInterface}), $self->getWeblisketSession()->getRole());
    return $self;
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        $self->addDomNodeInterface($self->{domNodeInterface});
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
        }
}

use java::lang::Object ();
use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
use org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics ();
use org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

