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

package org::allbinary::game::layer::special::AnalogInputBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::special::AnalogInputBuilder'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::special::AnalogInputBuilder::instance;
}


sub disable {
    my ($self, $inputProcessorArray, $collidableDestroyableDamageableLayer) = @_;
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialUpGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialUpGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialDownGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialDownGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialRightGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialRightGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialLeftGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialLeftGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::Special1GameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::Special1GameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM5 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM5')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::Special3GameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::Special3GameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
}


sub enable {
    my ($self, $inputProcessorArray, $collidableDestroyableDamageableLayer) = @_;
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
        do { my $ja = $inputProcessorArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM5 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM5')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor'))->new($collidableDestroyableDamageableLayer) };
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialUpGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialDownGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialRightGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialLeftGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::Special1GameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::Special3GameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor ();

1;

