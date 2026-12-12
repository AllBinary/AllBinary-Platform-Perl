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

package org::allbinary::media::audio::NoPlayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::BasicPlayer';

tie our $NO_PLAYER, 'java::lang::LazyStatic', sub { 'org::allbinary::media::audio::NoPlayer'->new() };


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
}


sub getContentType {
    my ($self) = @_;
    return $self->SUPER::getContentType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getContentType');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
}


sub getControl {
    my ($self, $controlType) = @_;
    return $self->SUPER::getControl(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getControl');
        return ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullControl'} // java::lang::Object::jload('org::allbinary::media::audio::NullControl'))->new();
}


sub getControls {
    my ($self) = @_;
    return $self->SUPER::getControls(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getControls');
        return [(undef) x (0)];
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::media::Control ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::media::audio::BasicPlayer ();
# lazy: use org::allbinary::media::audio::NullControl ();

1;

