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

package org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{cost} = 0 unless exists $self->{cost};
    $self->{types} = undef unless exists $self->{types};
}


sub createType {
    my ($class, $name, $type, $cost) = @_;
        my $types = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1);
        $types->add($type);
        return 'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'->new($name, $types, $cost);
}


sub new {
    my ($class, $name, $types, $cost) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $size = $types->size();
        my $typeArray = [(0) x ($size)];
        my $typeAsInteger = undef;
        my $type = 0;
        for (my $index = 0; $index < $size; $index++) {
            $typeAsInteger = ($types->get($index));
            $type = int($typeAsInteger // java::lang::Object::jnpe());
            if (!defined(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'))->getInstance()->getGeographicMapCellTypeArray()->[$type])) {
                ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'))->new($name, $type, $cost, 0);
            } else {
            }
            $typeArray->[$index] = $type;
        }
        $self->{name} = $name;
        $self->{cost} = $cost;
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


sub getTypes {
    my ($self) = @_;
        return $self->{types};
}


sub toString {
    my ($self) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = scalar(@{$self->{types}});
        for (my $index = 0; $index < $size; $index++) {
            $stringMaker->appendint($self->{types}->[$index])->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA});
        }
        return java::lang::Object::jstring($stringMaker);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListS ();

1;

