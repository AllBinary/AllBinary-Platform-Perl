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

package org::allbinary::game::layer::hud::basic::LapWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud';


sub _init_fields {
    my ($self) = @_;
    $self->{LAP_STR} = "Lap ";
    $self->{OF_STR} = " of ";
    $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $location, $direction, $basicColor) = @_;
    my $self = $class->SUPER::new($location, $direction, 2, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{updateMaxHeight} = 15;
        $self->{updateMaxWidth} = 40;
    return $self;
}


sub update {
    my ($self, $lapInfo) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::hud::LapInfo'))) && __PACKAGE__->can('SUPER::update');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{LAP_STR});
        $stringBuffer->appendint($lapInfo->getCurrentLap());
        $stringBuffer->append($self->{OF_STR});
        $stringBuffer->appendint($lapInfo->getTotalLaps());
        $self->{string} = java::lang::Object::jstring($stringBuffer);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paintString($graphics, $self->{string});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::game::layer::hud::LapInfo ();
# lazy: use org::allbinary::graphics::color::BasicColor ();

1;

