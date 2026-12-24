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

package org::allbinary::game::ag::ai::tactical::BasicRandomAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';


sub _init_fields {
    my ($self) = @_;
    $self->{i_random} = 0;
    $self->{inputProbability} = undef unless exists $self->{inputProbability};
    $self->{visitor} = undef unless exists $self->{visitor};
    $self->{keyArray} = [($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')), ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')), ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')), ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')), ($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')), ($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7')), ($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9'))];
    $self->{myRandomFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
}


sub new {
    my ($class, $ownerLayerInterface, $gameInput, $inputProbability, $visitor) = @_;
    @{$java::lang::Object::jpre{$class}}{'i_random'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{inputProbability} = $inputProbability;
        $self->{visitor} = $visitor;
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        if ($self->{inputProbability}->getTimeDelayHelper()->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
            $self->{i_random} = $self->{myRandomFactory}->getAbsoluteNextInt($self->{inputProbability}->getMax());
            my $repeat = 0;
            my $repeatLikelyhoodIntegerArray = $self->{inputProbability}->getRepeatLikelyhoodIntegerArray();
            if ($self->getLastKey() != -1 && int($repeatLikelyhoodIntegerArray->[$self->getLastKey()] // java::lang::Object::jnpe()) >= $self->{i_random}) {
                $repeat = 1;
            }
            if (!($repeat)) {
                my $likelyhoodIntegerArray = $self->{inputProbability}->getLikelyhoodIntegerArray();
                $self->{i_random} = $self->{myRandomFactory}->getAbsoluteNextInt($self->{inputProbability}->getMax());
                my $size = scalar(@{$self->{keyArray}});
                my $likelyhoodIntegerKeyArray = undef;
                for (my $index = 0; $index < $size; $index++) {
                    my $key = $self->{keyArray}->[$index];
                    $likelyhoodIntegerKeyArray = $likelyhoodIntegerArray->[$key];
                    if (scalar(@{$likelyhoodIntegerArray}) >= $key && defined($likelyhoodIntegerKeyArray->[0])) {
                        if ((0 + $self->{i_random}) >= int($likelyhoodIntegerKeyArray->[0] // java::lang::Object::jnpe()) && (0 + $self->{i_random}) < int($likelyhoodIntegerKeyArray->[1] // java::lang::Object::jnpe())) {
                            $self->setLastKey($key);
                            last;
                        }
                    }
                }
            }
            $self->{visitor}->visit($self);
        }
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::ag::ai::InputProbability ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();

1;

