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

package org::allbinary::game::ag::ai::BoundBounceAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';


sub _init_fields {
    my ($self) = @_;
    $self->{currentRelativeAngle} = 0;
    $self->{layerBounds} = undef unless exists $self->{layerBounds};
    $self->{boundsVisitorInterface} = undef unless exists $self->{boundsVisitorInterface};
}


sub new {
    my ($class, $ownerLayerInterface, $gameInput, $layerBounds, $boundsVisitorInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'currentRelativeAngle'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{layerBounds} = $layerBounds;
        $self->{boundsVisitorInterface} = $boundsVisitorInterface;
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        my $rectange = $self->{layerBounds}->getRectangleP();
        $graphics->drawRect($rectange->getPoint()->getX(), $rectange->getPoint()->getY(), $rectange->getWidth(), $rectange->getHeight());
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        $self->{layerBounds}->visit($self->{boundsVisitorInterface});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::bounds::BoundsVisitorInterface ();
# lazy: use org::allbinary::bounds::LayerBounds ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();

1;

