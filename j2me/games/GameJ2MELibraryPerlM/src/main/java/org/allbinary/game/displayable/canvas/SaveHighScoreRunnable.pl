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

package org::allbinary::game::displayable::canvas::SaveHighScoreRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{progressCanvas} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
    $self->{isLast} = 0 unless exists $self->{isLast};
    $self->{textBox} = undef unless exists $self->{textBox};
}


sub new {
    my ($class, $isLast, $textBox) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{isLast} = $isLast;
        $self->{textBox} = $textBox;
    return $self;
}


sub run {
    my ($self) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            if ($self->{isLast}) {
                $self->{textBox}->submit();
            } else {
                $self->{textBox}->saveHighScore();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, $self, "run", $e);
            $self->{progressCanvas}->end();
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::score::displayable::HighScoreTextBox ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

