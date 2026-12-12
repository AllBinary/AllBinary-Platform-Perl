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

package org::allbinary::graphics::GPoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $POINT_LABEL = "Point: ";

sub _init_fields {
    my ($self) = @_;
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
    $self->{z} = 0 unless exists $self->{z};
}


sub getInstance {
    my ($class, $point) = @_;
        return 'org::allbinary::graphics::GPoint'->new($point->getX(), $point->getY(), $point->getZ());
}


sub new {
    my ($class, $x, $y, $z) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{x} = $x;
        $self->{y} = $y;
        $self->{z} = $z;
    return $self;
}


sub getX {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{x}) & 0xffffffff));
}


sub getY {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{y}) & 0xffffffff));
}


sub getZ {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{z}) & 0xffffffff));
}


sub getRawX {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{x}) & 0xffffffff));
}


sub getRawY {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{y}) & 0xffffffff));
}


sub getRawZ {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{z}) & 0xffffffff));
}


sub toString {
    my ($self) = @_;
        return 'org::allbinary::graphics::GPoint'->toStringStatic($self->getX(), $self->getY(), $self->getZ());
}


sub toStringStatic {
    my ($class, $x, $y, $z) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $positionStrings = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
        $stringBuffer->append($org::allbinary::graphics::GPoint::POINT_LABEL);
        $stringBuffer->append($positionStrings->{X_LABEL});
        $stringBuffer->appendint($x);
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($positionStrings->{Y_LABEL});
        $stringBuffer->appendint($y);
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($positionStrings->{Z_LABEL});
        $stringBuffer->appendint($z);
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

