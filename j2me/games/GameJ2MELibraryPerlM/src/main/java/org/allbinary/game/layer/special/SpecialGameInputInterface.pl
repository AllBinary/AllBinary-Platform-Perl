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
package org::allbinary::game::layer::special::SpecialGameInputInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::PaintableInterface';



# throws Exception
sub up {
    my ($self) = @_;
    return $self->SUPER::up(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::up');
    die "abstract method up";
}


# throws Exception
sub down {
    my ($self) = @_;
    return $self->SUPER::down(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::down');
    die "abstract method down";
}


# throws Exception
sub right {
    my ($self) = @_;
    return $self->SUPER::right(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::right');
    die "abstract method right";
}


# throws Exception
sub left {
    my ($self) = @_;
    return $self->SUPER::left(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::left');
    die "abstract method left";
}


# throws Exception
sub strafeLeft {
    my ($self) = @_;
    return $self->SUPER::strafeLeft(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::strafeLeft');
    die "abstract method strafeLeft";
}


# throws Exception
sub strafeRight {
    my ($self) = @_;
    return $self->SUPER::strafeRight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::strafeRight');
    die "abstract method strafeRight";
}


# throws Exception
sub fire {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::fire(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::fire');
    die "abstract method fire";
}


# throws Exception
sub special1 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special1(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special1');
    die "abstract method special1";
}


# throws Exception
sub special2 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special2(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special2');
    die "abstract method special2";
}


# throws Exception
sub special3 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special3(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special3');
    die "abstract method special3";
}


# throws Exception
sub special4 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special4(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special4');
    die "abstract method special4";
}


# throws Exception
sub special5 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special5(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special5');
    die "abstract method special5";
}

# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();

1;

