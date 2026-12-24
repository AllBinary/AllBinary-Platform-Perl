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

package org::allbinary::game::displayable::canvas::PreGameLockableFormPaintableFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::ItemPaintableFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{lockedIndex} = 0 unless exists $self->{lockedIndex};
}


sub new {
    my ($class, $lockedIndex) = @_;
    @{$java::lang::Object::jpre{$class}}{'lockedIndex'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{lockedIndex} = $lockedIndex;
    return $self;
}


# throws Exception
sub getInstanceItemPaintable {
    my ($self, $paintableForm) = @_;
    return $self->SUPER::getInstanceItemPaintable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::PaintableForm'))) && __PACKAGE__->can('SUPER::getInstanceItemPaintable');
        return ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::PreGameLockablePaintable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::PreGameLockablePaintable'))->new($paintableForm, $self->{lockedIndex});
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::form::ItemPaintable ();
use org::allbinary::graphics::form::ItemPaintableFactory ();
# lazy: use org::allbinary::graphics::form::PaintableForm ();
# lazy: use org::allbinary::graphics::form::ScrollCurrentSelectionForm ();
# lazy: use org::allbinary::game::displayable::canvas::PreGameLockablePaintable ();

1;

