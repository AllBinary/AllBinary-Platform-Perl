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

package org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::canvas::transition::progress::ProgressRunnable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{ZOOM_OUT_AND_IN} = ['org::allbinary::animation::transition::TransistionTypes'->getInstance()->{ZOOM_OUT}, 'org::allbinary::animation::transition::TransistionTypes'->getInstance()->{ZOOM_IN}];
}


sub new {
    my ($class, $midletActivity, $progressCanvas) = @_;
    my $self = $class->SUPER::new($midletActivity, $progressCanvas);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            $self->{midletActivity}->onDismissProgress($self->{ZOOM_OUT_AND_IN});
        } catch ($e) {
            my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
        }
}

use java::lang::Object ();
use org::allbinary::animation::transition::TransistionTypes ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::communication::log::LogUtil ();
# use android::app::Activity ();
use org::allbinary::graphics::canvas::transition::progress::ProgressRunnable ();

1;

