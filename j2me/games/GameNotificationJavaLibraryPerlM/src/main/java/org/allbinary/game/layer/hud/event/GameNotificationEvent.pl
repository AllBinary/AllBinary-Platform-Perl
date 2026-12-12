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

package org::allbinary::game::layer::hud::event::GameNotificationEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{seconds} = undef unless exists $self->{seconds};
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK};
    $self->{removeable} = undef unless exists $self->{removeable};
}


sub new {
    my ($class, $anyType, $string, $seconds, $basicColor, $permanent) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
        $self->setString($string);
        $self->{seconds} = $seconds;
        $self->setBasicColorP($basicColor);
        $self->{removeable} = $permanent;
    return $self;
}


sub getString {
    my ($self) = @_;
    return $self->SUPER::getString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getString');
        return $self->{string};
}


sub getSeconds {
    my ($self) = @_;
    return $self->SUPER::getSeconds(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSeconds');
        return $self->{seconds};
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->{basicColor};
}


sub getPermanent {
    my ($self) = @_;
    return $self->SUPER::getPermanent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPermanent');
        return $self->{removeable};
}


sub setString {
    my ($self, $string) = @_;
    return $self->SUPER::setString(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setString');
        $self->{string} = $string;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->{basicColor} = $basicColor;
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

