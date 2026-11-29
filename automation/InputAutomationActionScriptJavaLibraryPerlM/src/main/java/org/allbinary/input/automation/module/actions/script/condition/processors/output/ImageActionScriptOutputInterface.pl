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

# Java interface
package org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface';



sub getImageTypes {
    my ($self) = @_;
    return $self->SUPER::getImageTypes(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImageTypes');
    die "abstract method getImageTypes";
}


sub setImageTypes {
    my ($self, $imageTypes) = @_;
    return $self->SUPER::setImageTypes(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageTypes');
    die "abstract method setImageTypes";
}


sub isSaved {
    my ($self) = @_;
    return $self->SUPER::isSaved(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSaved');
    die "abstract method isSaved";
}


sub setSaved {
    my ($self, $saved) = @_;
    return $self->SUPER::setSaved(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSaved');
    die "abstract method setSaved";
}


sub isDisplay {
    my ($self) = @_;
    return $self->SUPER::isDisplay(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDisplay');
    die "abstract method isDisplay";
}


sub setDisplay {
    my ($self, $display) = @_;
    return $self->SUPER::setDisplay(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDisplay');
    die "abstract method setDisplay";
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
    die "abstract method log";
}

use org::allbinary::input::automation::module::actions::script::condition::processors::output::ProfileActionScriptOutputInterface ();

1;

