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

package org::allbinary::util::ImmutableBasicArrayList;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::util::BasicArrayListS';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
}


sub new {
    my ($class, $name, $size) = @_;
    my $self = $class->SUPER::new($size);
    _init_fields($self);
        # super(...) made $self above
        $self->{name} = $name;
    return $self;
}


sub add {
    my ($self, $e) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{name}, $self);
        return 1;
}


sub addAt {
    my ($self, $index, $element) = @_;
    return $self->SUPER::addAt(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addAt');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{name}, $self);
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return $self->{name};
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::util::BasicArrayListS ();

1;

