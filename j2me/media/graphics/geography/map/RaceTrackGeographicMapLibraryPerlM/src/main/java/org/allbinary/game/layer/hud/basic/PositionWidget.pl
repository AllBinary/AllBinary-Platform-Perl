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

#super.paint(graphics, positionString, currentPostString, offset2, offset);
package org::allbinary::game::layer::hud::basic::PositionWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud';


sub _init_fields {
    my ($self) = @_;
    $self->{position} = 0 unless exists $self->{position};
    $self->{positionString} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $position, $location, $direction, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'position'} = (0); my $self = $class->SUPER::new($location, $direction, 2, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{updateMaxHeight} = 10;
        $self->{updateMaxWidth} = 40;
    return $self;
}


sub get {
    my ($self) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::get');
        return $self->{position};
}


sub set {
    my ($self, $position) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        $self->{position} = $position;
        $self->{positionString} = 'org::allbinary::game::layer::hud::basic::PositionWidget'->toString($self->get());
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paintString($graphics, $self->{positionString});
}


sub toString {
    my ($class, $position) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(("" . ($position)));
        if ($position == 1) {
            $stringBuffer->append("st");
        } elsif ($position == 2) {
            $stringBuffer->append("nd");
        } elsif ($position == 3) {
            $stringBuffer->append("rd");
        } else {
            $stringBuffer->append("th");
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::graphics::color::BasicColor ();

1;

