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

package org::allbinary::graphics::opengles::CurrentDisplayableFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::CurrentDisplayableFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{canvasStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{SET_DISPLAYABLE} = "setDisplayable";
    $self->{SET_RUNNABLE} = "setRunnable";
    $self->{CLEAR_RUNNABLE} = "clearRunnable";
    $self->{SET_USED_RUNNABLE} = "setUsedRunnable";
    $self->{RUNNABLE} = "Runnable: ";
    $self->{RUNNABLE_WAS_ALREADY_IN_USE} = "Runnable was already in use: ";
    $self->{DEFAULT_CHILD_NAME_LIST} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{displayable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullDisplayable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullDisplayable'))->getInstance();
    $self->{openGlReadydisplayable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullDisplayable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullDisplayable'))->getInstance();
    $self->{runnable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance();
    $self->{usedRunnable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::CurrentDisplayableFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{DEFAULT_CHILD_NAME_LIST}->add($self->{canvasStrings}->{ABOUT});
        $self->{DEFAULT_CHILD_NAME_LIST}->add($self->{canvasStrings}->{OPTIONS});
        $self->{DEFAULT_CHILD_NAME_LIST}->add(($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::NAME // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'NAME')));
        $self->{DEFAULT_CHILD_NAME_LIST}->add(($org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas::NAME // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas', 'NAME')));
        $self->{DEFAULT_CHILD_NAME_LIST}->add(($org::allbinary::game::score::displayable::HighScoresCanvas::NAME // java::lang::Object::jstatic('org::allbinary::game::score::displayable::HighScoresCanvas', 'NAME')));
    return $self;
}


sub setMyCanvas {
    my ($self, $displayable) = @_;
        if ((Scalar::Util::blessed($self->{displayable}) && $self->{displayable}->isa('org::allbinary::graphics::displayable::MyCanvas'))) {
            if ($displayable->hasChild($self->{displayable})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Child Displayable is already set for: ")->append($self->{stringUtil}->toString($displayable))), $self, $self->{SET_DISPLAYABLE});
                return;
            }
        }
        $self->setDisplayable($displayable);
}


sub setDisplayable {
    my ($self, $displayable) = @_;
        $self->{displayable} = $displayable;
        $self->setOpenGlReadydisplayable($displayable);
}


sub setOpenGlReadydisplayable {
    my ($self, $openGlReadydisplayable) = @_;
        $self->{openGlReadydisplayable} = $openGlReadydisplayable;
        $self->update();
}


sub getOpenGlReadydisplayable {
    my ($self) = @_;
        return $self->{openGlReadydisplayable};
}


sub setRunnable {
    my ($self, $runnable) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{RUNNABLE})->append($self->{stringUtil}->toString($runnable))), $self, $self->{SET_RUNNABLE});
        $self->{runnable} = $runnable;
        if (!java::lang::Object::jsame($self->{usedRunnable}, $self->{runnable})
            ) {
            $self->update();
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{RUNNABLE_WAS_ALREADY_IN_USE})->append($self->{stringUtil}->toString($runnable))), $self, $self->{SET_RUNNABLE});
        }
}


sub clearRunnable {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{RUNNABLE})->append($self->{stringUtil}->toString(($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance()))), $self, $self->{CLEAR_RUNNABLE});
        $self->setUsedRunnable(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance());
}


sub update {
    my ($self) = @_;
        {; # synchronized ($self)
            my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
            my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringMaker->append($self->{stringUtil}->toString($self->{openGlReadydisplayable}));
            if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT')) && !($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL}))) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringMaker->append($commonSeps->{SPACE})->append(($org::allbinary::game::layer::SWTUtil::SWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'SWT')))->append($commonSeps->{SPACE})->append($self->{RUNNABLE})->append($self->{stringUtil}->toString(($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance()))), $self, $self->{commonStrings}->{UPDATE});
                $self->setUsedRunnable(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance());
            } elsif (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringMaker->append($commonSeps->{SPACE})->append(($java::lang::Object::jloaded{'org::allbinary::graphics::GraphicsStrings'} // java::lang::Object::jload('org::allbinary::graphics::GraphicsStrings'))->getInstance()->{HTML})->append($commonSeps->{SPACE})->append($self->{RUNNABLE})->append($self->{stringUtil}->toString($self->{runnable}))), $self, $self->{commonStrings}->{UPDATE});
                $self->setUsedRunnable($self->{runnable});
            } elsif ((Scalar::Util::blessed($self->{openGlReadydisplayable}) && $self->{openGlReadydisplayable}->isa('org::allbinary::game::displayable::canvas::DemoCanvas')) || (Scalar::Util::blessed($self->{openGlReadydisplayable}) && $self->{openGlReadydisplayable}->isa('org::allbinary::game::displayable::canvas::AllBinaryGameCanvas')) || $features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringMaker->append($commonSeps->{SPACE})->append(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL}))->append($commonSeps->{SPACE})->append($self->{RUNNABLE})->append($self->{stringUtil}->toString($self->{runnable}))), $self, $self->{commonStrings}->{UPDATE});
                $self->setUsedRunnable($self->{runnable});
            } else {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringMaker->append($self->{RUNNABLE})->append($self->{stringUtil}->toString(($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance()))), $self, $self->{commonStrings}->{UPDATE});
                $self->setUsedRunnable(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance());
            }
        }
}


sub getDisplayable {
    my ($self) = @_;
        return $self->{displayable};
}


sub getUsedRunnable {
    my ($self) = @_;
        return $self->{usedRunnable};
}


sub setUsedRunnable {
    my ($self, $usedRunnable) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{RUNNABLE})->append($self->{stringUtil}->toString($self->{runnable}))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP})->append($self->{stringUtil}->toString($usedRunnable))), $self, $self->{SET_USED_RUNNABLE});
        $self->{usedRunnable} = $usedRunnable;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Displayable ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::DemoCanvas ();
use org::allbinary::game::displayable::canvas::GameInputMappingCanvas ();
use org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::GameRunnable ();
# lazy: use org::allbinary::game::displayable::canvas::NullDisplayable ();
# lazy: use org::allbinary::game::displayable::canvas::NullWaitGameRunnable ();
use org::allbinary::game::layer::SWTUtil ();
use org::allbinary::game::score::displayable::HighScoresCanvas ();
# lazy: use org::allbinary::graphics::GraphicsStrings ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();

1;

