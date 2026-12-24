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

package org::allbinary::logic::math::Orientation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::Orientation'->new(0, 0, 0) };
tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::Orientation'->new(0, 0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{yaw} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
    $self->{pitch} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
    $self->{roll} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
}


sub getInstance {
    my ($class, $yaw, $pitch, $roll) = @_;
        $org::allbinary::logic::math::Orientation::SINGLETON->{yaw}->setint($yaw);
        $org::allbinary::logic::math::Orientation::SINGLETON->{pitch}->setint($pitch);
        $org::allbinary::logic::math::Orientation::SINGLETON->{roll}->setint($roll);
        return $org::allbinary::logic::math::Orientation::SINGLETON;
}


sub new {
    my ($class, $yaw, $pitch, $roll) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{yaw}->setint($yaw);
        $self->{pitch}->setint($pitch);
        $self->{roll}->setint($roll);
    return $self;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Y: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{yaw}));
        $stringBuffer->append(" P: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{pitch}));
        $stringBuffer->append(" R: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{roll}));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();

1;

