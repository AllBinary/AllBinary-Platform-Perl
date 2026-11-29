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

package org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class, $source) = @_;
    my $self = $class->SUPER::new($source);
        # super(...) made $self above
    return $self;
}


sub getSource {
    my ($self) = @_;
    return $self->SUPER::getSource(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSource');
        return $self->SUPER::getSource();
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring($self);
}


sub getCommand {
    my ($self) = @_;
    return $self->SUPER::getCommand(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCommand');
        my $myEventSource = $self->getSource();
        return $myEventSource->getCommand();
}


sub getTreeNode {
    my ($self) = @_;
    return $self->SUPER::getTreeNode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTreeNode');
        my $myEventSource = $self->getSource();
        return $myEventSource->getTreeNode();
}


sub getAngle {
    my ($self) = @_;
    return $self->SUPER::getAngle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngle');
        my $myEventSource = $self->getSource();
        return $myEventSource->getAngle();
}

use java::lang::Object ();
# use javax::swing::tree::MutableTreeNode ();
# use java::util::EventObject ();

1;

