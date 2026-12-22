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

package org::allbinary::game::input::TestingInputSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AllBinaryGameLayer','org::allbinary::game::input::GameInputInterface';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::TestingInputSingleton'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{inputProcessorArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
    $self->{testInputPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::TestingInputSingleton::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')), ($java::lang::Object::jloaded{'org::allbinary::view::ViewPosition'} // java::lang::Object::jload('org::allbinary::view::ViewPosition'))->getInstanceD());
    _init_fields($self);
        # super(...) made $self above
        ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))->init($self->{inputProcessorArray});
    return $self;
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
}


sub initInputProcessorsForTestInput {
    my ($self, $aTestInputInterface) = @_;
    return $self->SUPER::initInputProcessorsForTestInput(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initInputProcessorsForTestInput');
        my $testInputInterface = $aTestInputInterface;
        $self->{testInputPaintable} = $testInputInterface;
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')); $ja->[$ji] = do {
            package org::allbinary::game::input::TestingInputSingleton::AnonymousN66410 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
            

            # throws Exception
            sub processEvent {
                my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                $self->{jcaptures}->{testInputInterface}->up();
            }
            }
            my $anonymous = 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66410'->can('new') ? 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66410'->new() : bless({}, 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66410'); $anonymous->{jcaptures}->{testInputInterface} = $testInputInterface; $anonymous
        } };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')); $ja->[$ji] = do {
            package org::allbinary::game::input::TestingInputSingleton::AnonymousN66558 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
            

            # throws Exception
            sub processEvent {
                my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                $self->{jcaptures}->{testInputInterface}->down();
            }
            }
            my $anonymous = 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66558'->can('new') ? 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66558'->new() : bless({}, 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66558'); $anonymous->{jcaptures}->{testInputInterface} = $testInputInterface; $anonymous
        } };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')); $ja->[$ji] = do {
            package org::allbinary::game::input::TestingInputSingleton::AnonymousN66706 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
            

            # throws Exception
            sub processEvent {
                my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                $self->{jcaptures}->{testInputInterface}->left();
            }
            }
            my $anonymous = 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66706'->can('new') ? 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66706'->new() : bless({}, 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66706'); $anonymous->{jcaptures}->{testInputInterface} = $testInputInterface; $anonymous
        } };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')); $ja->[$ji] = do {
            package org::allbinary::game::input::TestingInputSingleton::AnonymousN66854 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
            

            # throws Exception
            sub processEvent {
                my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                $self->{jcaptures}->{testInputInterface}->right();
            }
            }
            my $anonymous = 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66854'->can('new') ? 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66854'->new() : bless({}, 'org::allbinary::game::input::TestingInputSingleton::AnonymousN66854'); $anonymous->{jcaptures}->{testInputInterface} = $testInputInterface; $anonymous
        } };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7')); $ja->[$ji] = do {
            package org::allbinary::game::input::TestingInputSingleton::AnonymousN67002 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
            

            # throws Exception
            sub processEvent {
                my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                $self->{jcaptures}->{testInputInterface}->strafeLeft();
            }
            }
            my $anonymous = 'org::allbinary::game::input::TestingInputSingleton::AnonymousN67002'->can('new') ? 'org::allbinary::game::input::TestingInputSingleton::AnonymousN67002'->new() : bless({}, 'org::allbinary::game::input::TestingInputSingleton::AnonymousN67002'); $anonymous->{jcaptures}->{testInputInterface} = $testInputInterface; $anonymous
        } };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')); $ja->[$ji] = do {
            package org::allbinary::game::input::TestingInputSingleton::AnonymousN67150 { our @ISA = ('org::allbinary::game::input::GameInputProcessor', 'java::lang::Object');
            

            # throws Exception
            sub processEvent {
                my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
                $self->{jcaptures}->{testInputInterface}->strafeRight();
            }
            }
            my $anonymous = 'org::allbinary::game::input::TestingInputSingleton::AnonymousN67150'->can('new') ? 'org::allbinary::game::input::TestingInputSingleton::AnonymousN67150'->new() : bless({}, 'org::allbinary::game::input::TestingInputSingleton::AnonymousN67150'); $anonymous->{jcaptures}->{testInputInterface} = $testInputInterface; $anonymous
        } };
        ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))->init($self->{inputProcessorArray});
}


# throws Exception
sub processInputList {
    my ($self, $allbinaryLayerManager, $list) = @_;
    return $self->SUPER::processInputList(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::processInputList');
        my $key = 0;
        my $gameKeyEvent = undef;
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            $gameKeyEvent = ($list->{objectArray}->[$index]);
            $key = $gameKeyEvent->getKey();
            $self->{inputProcessorArray}->[$key]->processEvent($allbinaryLayerManager, ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE')));
        }
}


# throws Exception
sub processInput {
    my ($self, $allbinaryLayerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
        $self->processInputList($allbinaryLayerManager, $self->getGameKeyEventList());
        $self->getGameKeyEventList()->clear();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{testInputPaintable}->paint($graphics);
}


sub implmentsGameInputInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsGameInputInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsGameInputInterface');
        return 1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::game::layer::AllBinaryGameLayer ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::view::ViewPosition ();
use org::allbinary::game::input::GameInputInterface ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::GameInputProcessorUtil ();
use org::allbinary::game::input::GameInputProcessor ();

1;

