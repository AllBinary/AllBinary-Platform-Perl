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

package org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($self) = @_;
        my $likelyhoodIntegerArray = [map { [(undef) x (2)] } 1 .. (((((($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(10) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(10) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(14) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(14) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(18) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(18) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(22) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(22) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(26) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(26) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(30) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1'))]; my $ji = 0; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(30) };
        do { my $ja = $likelyhoodIntegerArray->[($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1'))]; my $ji = 1; $ja->[$ji] = $smallIntegerSingletonFactory->getAt(40) };
        my $repeatLikelyhoodIntegerArray = [(undef) x (((((($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(0) };
        do { my $ja = $repeatLikelyhoodIntegerArray; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')); $ja->[$ji] = $smallIntegerSingletonFactory->getAt(10) };
        my $inputProbability = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::InputProbability'} // java::lang::Object::jload('org::allbinary::game::ag::ai::InputProbability'))->new($likelyhoodIntegerArray, $repeatLikelyhoodIntegerArray, 42, ($org::allbinary::time::NoTimeDelayHelper::SINGLETON // java::lang::Object::jstatic('org::allbinary::time::NoTimeDelayHelper', 'SINGLETON')));
        return $inputProbability->toHashtable();
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::time::NoTimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::ag::ai::InputProbability ();

1;

