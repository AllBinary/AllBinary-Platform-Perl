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

package org::allbinary::math::AngleInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $ANGLE = "Angle: ";

sub _init_fields {
    my ($self) = @_;
    $self->{angleIncrementInfo} = undef unless exists $self->{angleIncrementInfo};
    $self->{angle} = 0;
    $self->{frameUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance();
}


sub getInstance {
    my ($class, $angleIncrement) = @_;
        return 'org::allbinary::math::AngleInfo'->new(($java::lang::Object::jloaded{'org::allbinary::math::AngleIncrementInfoFactory'} // java::lang::Object::jload('org::allbinary::math::AngleIncrementInfoFactory'))->getInstance()->getAt($angleIncrement));
}


sub new {
    my ($class, $angleIncrementInfo) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{angleIncrementInfo} = $angleIncrementInfo;
    return $self;
}


sub adjustAngle {
    my ($self, $frame) = @_;
        my $newAngle = (((((((($self->{angleIncrementInfo}->getAngleIncrement() * $frame) & 4294967295) ^ 2147483648) - 2147483648) - 90) & 4294967295) ^ 2147483648) - 2147483648);
        $self->setAngle(((int($self->{frameUtil}->adjustAngleToFrameAngle($newAngle)) + 32768) % 65536 - 32768));
}


sub getAngle {
    my ($self) = @_;
        return $self->{angle};
}


sub setAngle {
    my ($self, $angle) = @_;
        $self->{angle} = $angle;
}


sub getAngleIncrementInfo {
    my ($self) = @_;
        return $self->{angleIncrementInfo};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($org::allbinary::math::AngleInfo::ANGLE);
        $stringBuffer->appendshort($self->{angle});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->getAngleIncrementInfo()));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# lazy: use org::allbinary::math::AngleIncrementInfoFactory ();
# lazy: use org::allbinary::math::FrameUtil ();

1;

