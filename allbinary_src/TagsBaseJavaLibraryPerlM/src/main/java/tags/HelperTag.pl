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

package tags::HelperTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::PropertiesTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{tagHelperFactoryInterface} = undef unless exists $self->{tagHelperFactoryInterface};
    $self->{anyType} = undef unless exists $self->{anyType};
}


sub new {
    my ($class, $tagHelperFactoryInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->{tagHelperFactoryInterface} = $tagHelperFactoryInterface;
    return $self;
}


# throws Exception
sub setHelper {
    my ($self) = @_;
    return $self->SUPER::setHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setHelper');
        if (!defined($self->{anyType})) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAG})) {
                $self->{logUtil}->putF("Creating TagHelper with: \n" . java::lang::Object::jstring($self->getPropertiesHashMap()), $self, "doStartTag");
            }
            $self->{anyType} = $self->{tagHelperFactoryInterface}->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
        }
}


sub getHelper {
    my ($self) = @_;
    return $self->SUPER::getHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHelper');
        return $self->{anyType};
}


sub doEndTag {
    my ($self) = @_;
    return $self->SUPER::doEndTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doEndTag');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF("Tag Ended", $self, "doEndTag");
        }
        $self->{anyType} = undef;
        return unpack('l', pack('L', ($self->SUPER::doEndTag()) & 0xffffffff));
}

use java::lang::Object ();
use admin::taghelpers::TagHelperFactoryInterface ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use tags::PropertiesTag ();

1;

