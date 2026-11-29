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

package org::allbinary::android::api19::ActivityFractureUtilAPI19;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::api5::ActivityFractureUtilAPI5';

tie our $instance19, 'java::lang::LazyStatic', sub { 'org::allbinary::android::api19::ActivityFractureUtilAPI19'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::android::api19::ActivityFractureUtilAPI19::instance19;
}


sub setFullScreen {
    my ($self, $activity) = @_;
    return $self->SUPER::setFullScreen(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFullScreen');
        my $decorView = $activity->getWindow()->getDecorView();
        my $visibility = ($android::view::View::SYSTEM_UI_FLAG_IMMERSIVE_STICKY // java::lang::Object::jstatic('android::view::View', 'SYSTEM_UI_FLAG_IMMERSIVE_STICKY')) | ($android::view::View::SYSTEM_UI_FLAG_HIDE_NAVIGATION // java::lang::Object::jstatic('android::view::View', 'SYSTEM_UI_FLAG_HIDE_NAVIGATION')) | ($android::view::View::SYSTEM_UI_FLAG_FULLSCREEN // java::lang::Object::jstatic('android::view::View', 'SYSTEM_UI_FLAG_FULLSCREEN'));
        $decorView->setSystemUiVisibility($visibility);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::app::Activity ();
# use android::view::View ();
use org::allbinary::android::api5::ActivityFractureUtilAPI5 ();

1;

