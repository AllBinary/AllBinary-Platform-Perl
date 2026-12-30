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

package org::allbinary::game::score::displayable::HighScoreRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::thread::ARunnable';


sub _init_fields {
    my ($self) = @_;
    $self->{highScoresCanvas} = undef unless exists $self->{highScoresCanvas};
}


sub new {
    my ($class, $highScoresCanvas) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{highScoresCanvas} = $highScoresCanvas;
    return $self;
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $highScoresCanvas = $self->{highScoresCanvas};
        try {
            my $isHTML = ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML();
            if (!($isHTML)) {
                while (!($highScoresCanvas->{hasPainted})) {
                    'java::lang::Thread'->yield();
                }
                $highScoresCanvas->{hasPainted} = 0;
            }
            my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $systemWrapper = ($java::lang::Object::jloaded{'org::allbinary::logic::ABSystemWrapper'} // java::lang::Object::jload('org::allbinary::logic::ABSystemWrapper'))->getInstance();
            my $currentTimeMillis = $systemWrapper->currentTimeMillis();
            $logUtil->putF(java::lang::Object::jstring($stringMaker->append("HighScoresCanvas - Request repaint to be sure: ")->appendlong($currentTimeMillis)), $self, $commonStrings->{RUN});
            $highScoresCanvas->{repaintBehavior}->onChangeRepaint($highScoresCanvas);
            if (!($isHTML)) {
                while (!($highScoresCanvas->{hasPainted})) {
                    'java::lang::Thread'->yield();
                }
            }
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $logUtil->putF(java::lang::Object::jstring($stringMaker->append("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ")->appendlong($currentTimeMillis)), $self, $commonStrings->{RUN});
            $highScoresCanvas->executeUpdate();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::thread::ARunnable ();

1;

