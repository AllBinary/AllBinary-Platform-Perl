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

package org::allbinary::canvas::ProfilingRefreshHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::canvas::AndroidGameStatistics';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::canvas::ProfilingRefreshHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{firstTime} = 1;
    $self->{bestFrameProcessingTime} = 0 unless exists $self->{bestFrameProcessingTime};
    $self->{worstFrameProcessingTime} = 0 unless exists $self->{worstFrameProcessingTime};
    $self->{frameProcessingTimeElapsed} = 0 unless exists $self->{frameProcessingTimeElapsed};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::canvas::ProfilingRefreshHelper::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'firstTime', 'bestFrameProcessingTime', 'worstFrameProcessingTime', 'frameProcessingTimeElapsed'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub initView {
    my ($self, $view) = @_;
    return $self->SUPER::initView(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initView');
        $self->SUPER::initView($view);
        $self->{frameProcessingTimeElapsed} = $self->getTimeDelayHelper()->getStartTime();
        $self->{bestFrameProcessingTime} = 2147483647;
        $self->{worstFrameProcessingTime} = 0;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        $self->{frameProcessingTimeElapsed} = int(Time::HiRes::time() * 1000) - $self->{frameProcessingTimeElapsed};
        if ($self->{firstTime} != 1) {
            if ($self->{frameProcessingTimeElapsed} > $self->{worstFrameProcessingTime}) {
                $self->{worstFrameProcessingTime} = (((($self->{frameProcessingTimeElapsed}) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($self->{frameProcessingTimeElapsed} < $self->{bestFrameProcessingTime}) {
                $self->{bestFrameProcessingTime} = (((($self->{frameProcessingTimeElapsed}) & 4294967295) ^ 2147483648) - 2147483648);
            }
        } else {
            $self->{firstTime} = 0;
        }
        $self->SUPER::nextFrame();
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->SUPER::toString())->append(" Worst: ")->appendint($self->{worstFrameProcessingTime})->append(" Best: ")->appendint($self->{bestFrameProcessingTime}));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::view::View ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::canvas::AndroidGameStatistics ();
use java::lang::System ();

1;

