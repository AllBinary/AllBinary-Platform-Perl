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

package tags::PropertiesTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::CommandTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->{propertiesHashMap} = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
    return $self;
}


sub getPropertiesHashMap {
    my ($self) = @_;
    return $self->SUPER::getPropertiesHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPropertiesHashMap');
        return $self->{propertiesHashMap};
}


sub doEndTag {
    my ($self) = @_;
    return $self->SUPER::doEndTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doEndTag');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF("Tag Ended", $self, "doEndTag");
        }
        $self->{propertiesHashMap} = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        return unpack('l', pack('L', (java::lang::Object::jstatic('tags::PropertiesTag', 'EVAL_PAGE')) & 0xffffffff));
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use tags::CommandTag ();

1;

