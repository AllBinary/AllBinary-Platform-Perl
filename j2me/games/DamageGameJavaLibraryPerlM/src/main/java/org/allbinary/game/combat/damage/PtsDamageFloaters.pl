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

package org::allbinary::game::combat::damage::PtsDamageFloaters;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::damage::DamageFloaters';

tie our $basicColorArrayIndexer, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorArrayIndexer'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorArrayIndexer'))->new([($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLUE}]) };

sub _init_fields {
    my ($self) = @_;
    $self->{basicSetColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))->getInstance();
    $self->{layerInterface} = undef unless exists $self->{layerInterface};
    $self->{lastDamage} = [(0) x (5)];
    $self->{lastDamageString} = [map { [("\0") x (0)] } 1 .. (5)];
    $self->{lastDamageStringSizeArray} = [(0) x (5)];
    $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(5);
    $self->{primitiveLongUtil} = undef unless exists $self->{primitiveLongUtil};
    $self->{myRandomFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
}


sub new {
    my ($class, $layerInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{primitiveLongUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongUtil'))->createPowerOfTen(100000);
        $self->{layerInterface} = $layerInterface;
        my $CHAR_ARRAY = ($java::lang::Object::jloaded{'org::allbinary::logic::java::character::CharArrayFactory'} // java::lang::Object::jload('org::allbinary::logic::java::character::CharArrayFactory'))->getInstance()->getZeroCharArray();
        for (my $index = ((((scalar(@{$self->{lastDamageString}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{lastDamageString}->[$index] = $CHAR_ARRAY;
        }
    return $self;
}


sub add {
    my ($self, $damage) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        my $index = $self->{circularIndexUtil}->getIndex();
        $self->{lastDamage}->[$index] = $damage;
        do { my $ja = $self->{lastDamageString}; my $ji = $index; $ja->[$ji] = $self->{primitiveLongUtil}->getCharArray($self->{lastDamage}->[$index]) };
        do { my $ja = $self->{lastDamageStringSizeArray}; my $ji = $index; $ja->[$ji] = $self->{primitiveLongUtil}->getCurrentTotalDigits() };
        $self->{circularIndexUtil}->next();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        my $viewPosition = $self->{layerInterface}->getViewPosition();
        my $x = $viewPosition->getX();
        my $y = $viewPosition->getY();
        for (my $index = ((((scalar(@{$self->{lastDamage}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if ($self->{lastDamage}->[$index] != 0) {
                my $delta = ((((10 * ((((($index + 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{basicSetColorUtil}->setBasicColorP($graphics, $org::allbinary::game::combat::damage::PtsDamageFloaters::basicColorArrayIndexer->get());
                $graphics->drawChars(do { my $jc = $self->{lastDamageString}->[$index]; $jc }, 0, (0 + $self->{lastDamageStringSizeArray}->[$index]), (((($x - $self->{myRandomFactory}->getNextInt($delta)) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $delta) & 4294967295) ^ 2147483648) - 2147483648), 0);
                $org::allbinary::game::combat::damage::PtsDamageFloaters::basicColorArrayIndexer->next();
            }
            $self->{lastDamage}->[$index] = 0;
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorArrayIndexer ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::java::character::CharArrayFactory ();
# lazy: use org::allbinary::logic::math::PrimitiveLongUtil ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::combat::damage::DamageFloaters ();

1;

