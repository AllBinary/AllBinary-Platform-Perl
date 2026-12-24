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

package org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{types} = undef unless exists $self->{types};
}


sub createType {
    my ($class, $type) = @_;
        my $types = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1);
        $types->add(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt($type));
        my $basicPlatormGeographicMapCellType = 'org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType'->new($types);
        return $basicPlatormGeographicMapCellType;
}


sub new {
    my ($class, $types) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $size = $types->size();
        my $typeArray = [(0) x ($size)];
        my $typeAsInteger = undef;
        my $type = 0;
        for (my $index = 0; $index < $size; $index++) {
            $typeAsInteger = ($types->get($index));
            $type = int($typeAsInteger // java::lang::Object::jnpe());
            ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellType'))->new($type, 0);
            $typeArray->[$index] = $type;
        }
        $self->{types} = $typeArray;
    return $self;
}


sub isType {
    my ($self, $type) = @_;
        return $self->hasType($type->getType());
}


sub hasType {
    my ($self, $type) = @_;
        my $size = scalar(@{$self->{types}});
        for (my $index = 0; $index < $size; $index++) {
            if ($self->{types}->[$index] == $type) {
                return 1;
            }
        }
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListS ();

1;

