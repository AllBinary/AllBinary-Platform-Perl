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

package org::allbinary::graphics::draw::KeyValueDrawString;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{LABEL} = undef unless exists $self->{LABEL};
    $self->{labelX} = 0 unless exists $self->{labelX};
    $self->{valueX} = 0 unless exists $self->{valueX};
    $self->{value} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $label, $x) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{LABEL} = $label;
        $self->{labelX} = $x;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
        my $labelWidth = (((($graphics->getFont()->stringWidth($self->{LABEL}) - length($self->{LABEL})) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{valueX} = (((($labelWidth + $self->{labelX}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub paint {
    my ($self, $graphics, $y) = @_;
        $self->{myFontProcessor}->process($graphics);
        $graphics->drawString($self->{LABEL}, $self->{labelX}, $y, 0);
        $graphics->drawString($self->{value}, $self->{valueX}, $y, 0);
}


sub update {
    my ($self, $value) = @_;
        $self->{value} = $value;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

