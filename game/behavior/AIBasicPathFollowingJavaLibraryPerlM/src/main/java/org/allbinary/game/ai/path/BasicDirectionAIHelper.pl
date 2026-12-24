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

package org::allbinary::game::ai::path::BasicDirectionAIHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{angleInfo} = undef unless exists $self->{angleInfo};
}


sub new {
    my ($class, $name, $angleInfo) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{angleInfo} = $angleInfo;
    return $self;
}


sub turnAI {
    my ($self, $frame) = @_;
        my $keyDirection = -1;
        my $directionAngle = $self->{angleInfo}->getAngleIncrementInfo()->getFrameAngle($frame);
        my $angle = $self->{angleInfo}->getAngle();
        my $degrees = ((((abs((((($directionAngle - $angle) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        if ($degrees < 180) {
            if ($angle > $directionAngle) {
                $keyDirection = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'));
            } elsif ($angle < $directionAngle) {
                $keyDirection = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'));
            }
        } else {
            if ($angle > $directionAngle) {
                $keyDirection = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'));
            } elsif ($angle < $directionAngle) {
                $keyDirection = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'));
            }
        }
        return $keyDirection;
}


sub getAIKeyPressed {
    my ($self, $frame) = @_;
        my $angle = ((int($self->{angleInfo}->getAngleIncrementInfo()->getFrameAngle(int($frame // java::lang::Object::jnpe()))) + 32768) % 65536 - 32768);
        if ($self->{angleInfo}->getAngle() != $angle) {
            return $self->turnAI(int($frame // java::lang::Object::jnpe()));
        } else {
            return ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'));
        }
}


sub getAIKeyPressedFromDirection {
    my ($self, $geographicMapDirectionData) = @_;
        my $keyDirection = -1;
        my $angleIncrementInfo = $self->{angleInfo}->getAngleIncrementInfo();
        my $directionFactory = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
        if (java::lang::Object::jsame($geographicMapDirectionData, $directionFactory->{DOWN})
            ) {
            $keyDirection = $self->getAIKeyPressed($angleIncrementInfo->{DOWN_FRAME});
        } elsif (java::lang::Object::jsame($geographicMapDirectionData, $directionFactory->{UP})
            ) {
            $keyDirection = $self->getAIKeyPressed($angleIncrementInfo->{UP_FRAME});
        } elsif (java::lang::Object::jsame($geographicMapDirectionData, $directionFactory->{LEFT})
            ) {
            $keyDirection = $self->getAIKeyPressed($angleIncrementInfo->{LEFT_FRAME});
        } elsif (java::lang::Object::jsame($geographicMapDirectionData, $directionFactory->{RIGHT})
            ) {
            $keyDirection = $self->getAIKeyPressed($angleIncrementInfo->{RIGHT_FRAME});
        }
        return $keyDirection;
}


sub getAngleInfoP {
    my ($self) = @_;
        return $self->{angleInfo};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::math::AngleIncrementInfo ();
# lazy: use org::allbinary::math::AngleInfo ();

1;

