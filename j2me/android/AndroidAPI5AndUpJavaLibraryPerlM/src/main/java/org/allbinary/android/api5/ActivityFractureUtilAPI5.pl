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

package org::allbinary::android::api5::ActivityFractureUtilAPI5;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::api1::ActivityFractureUtilAPI1';

tie our $instance5, 'java::lang::LazyStatic', sub { 'org::allbinary::android::api5::ActivityFractureUtilAPI5'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{FEATURE_TOUCHSCREEN_MULTITOUCH} = "android.hardware.touchscreen.multitouch";
    $self->{FEATURE_TOUCHSCREEN} = "android.hardware.touchscreen";
    $self->{FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT} = "android.hardware.touchscreen.multitouch.distinct";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::android::api5::ActivityFractureUtilAPI5::instance5;
}


sub process {
    my ($self, $activity) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        my $touchScreenFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))->getInstance();
        my $touchScreenTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenTypeFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenTypeFactory'))->getInstance();
        $touchScreenFactory->setTouch($self->isTouch($activity));
        $touchScreenFactory->setMultiTouch($self->isMultiTouch($activity));
        $touchScreenFactory->setMultiTouchDistinct($self->isMultiTouchDistinct($activity));
        $touchScreenTypeFactory->update($activity);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($touchScreenFactory), $self, $commonStrings->{PROCESS});
}


sub isTouch {
    my ($self, $activity) = @_;
    return $self->SUPER::isTouch(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isTouch');
        return $self->isFeature($activity, $self->{FEATURE_TOUCHSCREEN});
}


sub isMultiTouch {
    my ($self, $activity) = @_;
    return $self->SUPER::isMultiTouch(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isMultiTouch');
        return $self->isFeature($activity, $self->{FEATURE_TOUCHSCREEN_MULTITOUCH});
}


sub isMultiTouchDistinct {
    my ($self, $activity) = @_;
    return $self->SUPER::isMultiTouchDistinct(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isMultiTouchDistinct');
        return $self->isFeature($activity, $self->{FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT});
}


sub isFeature {
    my ($self, $activity, $property) = @_;
    return $self->SUPER::isFeature(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::isFeature');
        return $activity->getPackageManager()->hasSystemFeature($property);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::app::Activity ();
# lazy: use org::allbinary::input::motion::button::TouchScreenTypeFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
use org::allbinary::android::api1::ActivityFractureUtilAPI1 ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();

1;

