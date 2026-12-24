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

package org::allbinary::graphics::color::BasicColor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';
use overload 'int' => sub { $_[0]->intValue() }, fallback => 1;


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{value} = 0 unless exists $self->{value};
    $self->{redComponent} = 0.0 unless exists $self->{redComponent};
    $self->{greenComponent} = 0.0 unless exists $self->{greenComponent};
    $self->{blueComponent} = 0.0 unless exists $self->{blueComponent};
    $self->{alphaComponent} = 0.0 unless exists $self->{alphaComponent};
    $self->{red} = 0 unless exists $self->{red};
    $self->{green} = 0 unless exists $self->{green};
    $self->{blue} = 0 unless exists $self->{blue};
    $self->{alpha} = 0 unless exists $self->{alpha};
}


sub new {
    my ($class, $alphaValue, $value, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        my $tempValue = 0;
        my $basicColorUtil = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance();
        if ($basicColorUtil->{isAlpha}) {
            if ($basicColorUtil->{ffOpaque}) {
                $tempValue = (((($alphaValue | $value) & 4294967295) ^ 2147483648) - 2147483648);
            } else {
                $tempValue = ((((0x00000000 | $value) & 4294967295) ^ 2147483648) - 2147483648);
            }
        } else {
            $tempValue = $value;
        }
        my $alphaInt = ((do { use integer; $tempValue >> 24 }) & 255);
        $self->{alpha} = ((int($alphaInt) + 32768) % 65536 - 32768);
        $self->{alphaComponent} = ($alphaInt) / 255.0;
        my $redInt = ((do { use integer; $tempValue >> 16 }) & 255);
        $self->{red} = ((int($redInt) + 32768) % 65536 - 32768);
        $self->{redComponent} = ($redInt) / 255.0;
        my $greenInt = ((do { use integer; $tempValue >> 8 }) & 255);
        $self->{green} = ((int($greenInt) + 32768) % 65536 - 32768);
        $self->{greenComponent} = ($greenInt) / 255.0;
        my $blueInt = (($tempValue) & 255);
        $self->{blue} = ((int($blueInt) + 32768) % 65536 - 32768);
        $self->{blueComponent} = ($blueInt) / 255.0;
        $self->{value} = $tempValue;
    return $self;
}


sub intValue {
    my ($self) = @_;
        return $self->{value};
}


sub toInt {
    my ($self) = @_;
        return $self->{value};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("BasicColor: ");
        $stringBuffer->append("Alpha: ");
        $stringBuffer->appendshort($self->{alpha});
        $stringBuffer->append(" Red: ");
        $stringBuffer->appendshort($self->{red});
        $stringBuffer->append(" Green: ");
        $stringBuffer->appendshort($self->{green});
        $stringBuffer->append(" Blue: ");
        $stringBuffer->appendshort($self->{blue});
        $stringBuffer->append(" Value: ");
        $stringBuffer->appendint($self->{value});
        return java::lang::Object::jstring($stringBuffer);
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getRedComponent {
    my ($self) = @_;
        return $self->{redComponent};
}


sub getGreenComponent {
    my ($self) = @_;
        return $self->{greenComponent};
}


sub getBlueComponent {
    my ($self) = @_;
        return $self->{blueComponent};
}


sub getAlphaComponent {
    my ($self) = @_;
        return $self->{alphaComponent};
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# use jsinterop::annotations::JsProperty ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();

1;

