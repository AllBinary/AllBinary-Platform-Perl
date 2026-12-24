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

package org::allbinary::thread::ThreadFactoryUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::thread::ThreadFactoryUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::thread::ThreadFactoryUtil::instance;
}


sub getInstanceGameCanvasRunnable {
    my ($self, $runnable) = @_;
        return $self->getInstanceType($runnable, $runnable->getType());
}


sub getInstanceForRunnable {
    my ($self, $runnable) = @_;
        return $self->getInstanceType($runnable, $runnable->getType());
}


sub getInstanceType {
    my ($self, $runnable, $type) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            if ($type == ($org::allbinary::game::displayable::canvas::DemoCanvas::TYPE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::DemoCanvas', 'TYPE')) || $type == ($org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::TYPE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::AllBinaryGameCanvas', 'TYPE'))) {
                my $demoGameSingleThreadStartRunnable = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable'))->new($runnable);
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($runnable))), $self, $commonStrings->{CONSTRUCTOR});
                my $primaryThreadPool = ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))->getInstance();
                $primaryThreadPool->runTask($demoGameSingleThreadStartRunnable);
            } else {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Using Pseudo Thread for Runnable under PlayN/HTML5: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($runnable))), $self, $commonStrings->{CONSTRUCTOR});
                my $primaryThreadPool = ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))->getInstance();
                $primaryThreadPool->runTask($runnable);
            }
        }
        my $thread = 'java::lang::Thread'->new($runnable, java::lang::Object::jstring($runnable));
        $self->{logUtil}->putF(java::lang::Object::jstring($thread), $self, $commonStrings->{CONSTRUCTOR});
        return $thread;
}


sub start {
    my ($self, $thread) = @_;
        $thread->start();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::canvas::RunnableCanvas ();
use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
use org::allbinary::game::displayable::canvas::DemoCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface ();
# lazy: use org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::PrimaryThreadPool ();
use java::lang::Thread ();

1;

