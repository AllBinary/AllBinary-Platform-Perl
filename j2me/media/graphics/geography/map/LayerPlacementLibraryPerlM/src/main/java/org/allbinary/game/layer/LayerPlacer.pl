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

package org::allbinary::game::layer::LayerPlacer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{enumerationUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::EnumerationUtil'} // java::lang::Object::jload('org::allbinary::util::EnumerationUtil'))->getInstance();
    $self->{layerInterfaceVisitor} = undef unless exists $self->{layerInterfaceVisitor};
    $self->{dimension} = undef unless exists $self->{dimension};
}


sub new {
    my ($class, $layerInterfaceVisitor, $dimension) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{layerInterfaceVisitor} = $layerInterfaceVisitor;
        $self->{dimension} = $dimension;
    return $self;
}


# throws Exception
sub processList {
    my ($self, $list) = @_;
        my $size = $list->size();
        my $layerPlacementInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $layerPlacementInterface = $list->{objectArray}->[$index];
            $self->process($layerPlacementInterface);
        }
}


# throws Exception
sub process {
    my ($self, $layerPlacementInterface) = @_;
        my $relativePoint = $self->getPoint($layerPlacementInterface);
        my $layerInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::layer::LayerInterfaceFactory'} // java::lang::Object::jload('org::allbinary::layer::LayerInterfaceFactory'))->getInstance();
        my $hashtable = $layerPlacementInterface->getInstance();
        my $enumeration = $hashtable->keys();
        my $point = undef;
        my $layerHashtable = undef;
        my $x = 0;
        my $y = 0;
        my $z = 0;
        my $layerInterface = undef;
        while ($self->{enumerationUtil}->hasMoreElements($enumeration)) {
            $point = $self->{enumerationUtil}->nextElement($enumeration);
            $layerHashtable = $hashtable->get($point);
            $x = (((($point->getX() + $relativePoint->getX()) & 4294967295) ^ 2147483648) - 2147483648);
            $y = (((($point->getY() + $relativePoint->getY()) & 4294967295) ^ 2147483648) - 2147483648);
            $z = (((($point->getZ() + $relativePoint->getZ()) & 4294967295) ^ 2147483648) - 2147483648);
            $layerInterface = $layerInterfaceFactory->getNexInstance($layerHashtable, $x, $y, $z);
            $self->{layerInterfaceVisitor}->visit($layerInterface);
        }
}


# throws Exception
sub getPoint {
    my ($self, $layerPlacementInterface) = @_;
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
        my $layerPlacementType = $layerPlacementInterface->getLayerType();
        if (java::lang::Object::jsame($layerPlacementType, ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementTypeFactory'))->getInstance()->{MAP})
            ) {
            my $width = $layerPlacementInterface->getWidth();
            my $height = $layerPlacementInterface->getHeight();
            my $x = (int(((((($self->{dimension}->getX() - $width) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            my $y = (int(((((($self->{dimension}->getY() - $height) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            return $pointFactory->createXY($x, $y);
        } elsif (java::lang::Object::jsame($layerPlacementType, ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementTypeFactory'))->getInstance()->{UP})
            ) {
            my $width = $layerPlacementInterface->getWidth();
            my $height = $layerPlacementInterface->getHeight();
            my $x = (int(((((($self->{dimension}->getX() - $width) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            my $y = ((((-($height)) & 4294967295) ^ 2147483648) - 2147483648);
            return $pointFactory->createXY($x, $y);
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "PlacementType Not Recognized");
        }
}

use java::lang::Object ();
use java::util::Enumeration ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::LayerInterfaceFactory ();
# lazy: use org::allbinary::layer::LayerInterfaceVisitor ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::EnumerationUtil ();
# lazy: use org::allbinary::game::layer::LayerPlacementTypeFactory ();

1;

