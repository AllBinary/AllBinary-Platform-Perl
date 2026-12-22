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

package org::allbinary::graphics::canvas::transition::progress::ProgressRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::thread::ARunnable';


sub _init_fields {
    my ($self) = @_;
    $self->{midletActivity} = undef unless exists $self->{midletActivity};
    $self->{progressCanvas} = undef unless exists $self->{progressCanvas};
}


sub new {
    my ($class, $midletActivity, $progressCanvas) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $midletActivity2 = $midletActivity;
        $self->{midletActivity} = $midletActivity2;
        $self->{progressCanvas} = $progressCanvas;
    return $self;
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
}

use java::lang::Object ();
# use android::app::Activity ();
# lazy: use org::allbinary::android::activity::MidletActivityBase ();
# lazy: use org::allbinary::android::activity::SimpleProgressActivityInterface ();
use org::allbinary::thread::ARunnable ();

1;

