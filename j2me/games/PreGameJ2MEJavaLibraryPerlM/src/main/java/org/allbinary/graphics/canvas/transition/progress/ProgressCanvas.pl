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

package org::allbinary::graphics::canvas::transition::progress::ProgressCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::RunnableCanvas','org::allbinary::graphics::paint::PaintableInterface','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{hasPainted} = 0 unless exists $self->{hasPainted};
    $self->{backgroundBasicColor} = undef unless exists $self->{backgroundBasicColor};
    $self->{GAUGE_PAINTABLE} = 'org::allbinary::graphics::canvas::transition::progress::ProgressPaintable'->new($self);
    $self->{maxValue} = 100.0;
    $self->{gauge} = undef unless exists $self->{gauge};
    $self->{TEXT} = $self->{commonStrings}->{LOADING};
    $self->{updateMyFontProcessor} = 'org::allbinary::graphics::font::UpdateMyFontProcessor'->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{allbinaryMidlet} = 'org::allbinary::midlet::AllBinaryMidlet'->getNullInstance();
    $self->{value} = 0.0 unless exists $self->{value};
    $self->{text} = $self->{TEXT};
    $self->{background} = 1;
    $self->{paintable} = $self->{GAUGE_PAINTABLE};
    $self->{inProgress} = 0;
    $self->{IN_GAME_PROCESSOR} = do {
        package org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866 { our @ISA = ('org::allbinary::canvas::Processor', 'java::lang::Object');
        

        # throws Exception
        sub process {
            my ($self) = @_;
            $self->{pathFindingThreadPool}->runAPriorityTask();
        }
        sub _init_anonymous_fields {
            my ($self) = @_;
            $self->{pathFindingThreadPool} = 'org::allbinary::thread::PathFindingThreadPool'->getInstance();
        }
        }
        my $anonymous = 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866'->can('new') ? 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866'->new() : bless({}, 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866'); $anonymous->{jouter} = $self; $anonymous->_init_anonymous_fields(); $anonymous
    };
    $self->{inGameProcessor} = 'org::allbinary::canvas::Processor'->getInstance();
    $self->{progressEndListener} = ($org::allbinary::graphics::canvas::transition::progress::ProgressEndListener::instance // java::lang::Object::jstatic('org::allbinary::graphics::canvas::transition::progress::ProgressEndListener', 'instance'));
    $self->{backgroundLabel} = "Background AI Game Loading...";
    $self->{START_BACKGROUND} = "startBackground";
    $self->{ADD_PORTION} = "addPortion";
    $self->{ADD_EARLY_PORTION} = "addEarlyPortion";
}


sub new {
    my ($class, $title, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new(($javax::microedition::lcdui::NullCommandListener::NULL_COMMAND_LISTENER // java::lang::Object::jstatic('javax::microedition::lcdui::NullCommandListener', 'NULL_COMMAND_LISTENER')), 'org::allbinary::graphics::displayable::CanvasStrings'->getInstance()->{EMPTY_CHILD_NAME_LIST}, 0);
    _init_fields($self);
        # super(...) made $self above
        $self->{backgroundBasicColor} = $backgroundBasicColor;
        $self->{gauge} = 'org::allbinary::graphics::form::item::ABCustomGaugeItem'->new('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, int($self->{maxValue}), 0, $backgroundBasicColor, $foregroundBasicColor);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{gauge}->setHeight($font->getHeight() + 2);
        $self->{myFontProcessor} = 'org::allbinary::graphics::font::MyFontProcessor'->getInstance();
}


sub init {
    my ($self, $gameMidlet) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::midlet::AllBinaryMidlet'))) && __PACKAGE__->can('SUPER::init');
        $self->{allbinaryMidlet} = $gameMidlet;
}


# throws Exception
sub update {
    my ($self, $graphics) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
}


sub getMaxValue {
    my ($self) = @_;
    return $self->SUPER::getMaxValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxValue');
        return $self->{maxValue};
}


sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{START_METHOD_NAME});
        $self->setBackground(1);
        $self->{gauge}->setHeight(30);
        $self->{gauge}->setLabel($self->{commonStrings}->{PLEASE_WAIT});
        $self->setText($self->{TEXT});
        $self->setValue(0);
        $self->{inGameProcessor} = 'org::allbinary::canvas::Processor'->getInstance();
        $self->{paintable} = $self->{GAUGE_PAINTABLE};
        $self->{inProgress} = 1;
}


sub startBackground {
    my ($self, $background) = @_;
    return $self->SUPER::startBackground(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::startBackground');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{START_BACKGROUND});
        $self->setBackground($background);
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
        $self->{gauge}->setLabel($self->{backgroundLabel});
        $self->setText($self->{TEXT});
        $self->setValue(0);
        $self->{inGameProcessor} = 'org::allbinary::canvas::Processor'->getInstance();
        $self->{paintable} = $self->{GAUGE_PAINTABLE};
}


sub endActual {
    my ($self) = @_;
    return $self->SUPER::endActual(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::endActual');
        $self->{allbinaryMidlet}->commandAction('org::allbinary::game::commands::GameCommandsFactory'->getInstance()->{SHOW_GAME_CANVAS}, ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')));
        $self->{inProgress} = 0;
        $self->inGame();
}


sub inGame {
    my ($self) = @_;
    return $self->SUPER::inGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::inGame');
        $self->{progressEndListener}->onEndEvent();
        $self->{inGameProcessor} = $self->{IN_GAME_PROCESSOR};
}


sub end {
    my ($self) = @_;
    return $self->SUPER::end(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{END_METHOD_NAME});
        $self->{gauge}->setValue($self->getMaxValue());
        $self->endActual();
        $self->{paintable} = 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
}


sub endFromInitialLazyLoadingComplete {
    my ($self) = @_;
    return $self->SUPER::endFromInitialLazyLoadingComplete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::endFromInitialLazyLoadingComplete');
        $self->{progressEndListener}->onEndEvent();
        $self->{gauge}->setValue($self->getMaxValue());
        $self->{inGameProcessor} = $self->{IN_GAME_PROCESSOR};
}


sub isInGame {
    my ($self) = @_;
    return $self->SUPER::isInGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isInGame');
        if (java::lang::Object::jsame($self->{inGameProcessor}, $self->{IN_GAME_PROCESSOR})
            ) {
            return 1;
        }
        return 0;
}


sub endIfPaintedSinceStart {
    my ($self) = @_;
    return $self->SUPER::endIfPaintedSinceStart(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::endIfPaintedSinceStart');
}


sub addEarlyPortion {
    my ($self, $value, $text, $index) = @_;
    return $self->SUPER::addEarlyPortion(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addEarlyPortion');
        $self->setText(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($text)->append(java::lang::Object::jstring('org::allbinary::logic::math::SmallIntegerSingletonFactory'->getInstance()->getAt($index)))));
        $self->{gauge}->setValue($self->{gauge}->getValue() + $self->getMaxValue() / $value);
}


sub addPortion {
    my ($self, $value, $text, $index) = @_;
    return $self->SUPER::addPortion(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addPortion');
        $self->setText(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($text)->append(java::lang::Object::jstring('org::allbinary::logic::math::SmallIntegerSingletonFactory'->getInstance()->getAt($index)))));
        'org::allbinary::logic::communication::log::PreLogUtil'->put($self->{text}, $self, $self->{ADD_PORTION});
        $self->{gauge}->setValue($self->{gauge}->getValue() + $self->getMaxValue() / $value);
}


sub addNormalPortion {
    my ($self, $value, $text) = @_;
    return $self->SUPER::addNormalPortion(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addNormalPortion');
        if ($self->{text} ne $text) {
            'org::allbinary::logic::communication::log::PreLogUtil'->put($text, $self, $self->{ADD_PORTION});
        }
        $self->setText($text);
        $self->{gauge}->setValue($self->{gauge}->getValue() + $self->getMaxValue() / $value);
}


sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
        $self->{value} = $value;
        $self->{gauge}->setValue($value);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{paintable}->paint($graphics);
}


sub paint2 {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint2');
        $self->{myFontProcessor}->process($graphics);
        $graphics->setColor(int($self->{backgroundBasicColor}));
        $graphics->fillRect(0, 0, $self->{displayInfo}->getLastWidth(), $self->{displayInfo}->getLastHeight());
        $self->{gauge}->paintXY($graphics, 0, 0);
        $self->{hasPainted} = 1;
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
}


sub getValue {
    my ($self) = @_;
    return $self->SUPER::getValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getValue');
        return $self->{value};
}


sub setText {
    my ($self, $text) = @_;
    return $self->SUPER::setText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setText');
        $self->{text} = $text;
}


sub getText {
    my ($self) = @_;
    return $self->SUPER::getText(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getText');
        return $self->{text};
}


sub setBackground {
    my ($self, $background) = @_;
    return $self->SUPER::setBackground(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBackground');
        $self->{background} = $background;
}


sub isBackground {
    my ($self) = @_;
    return $self->SUPER::isBackground(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isBackground');
        return $self->{background};
}

use java::lang::Object ();
use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::NullCanvas ();
use javax::microedition::lcdui::NullCommandListener ();
use org::allbinary::canvas::Processor ();
use org::allbinary::canvas::RunnableCanvas ();
use org::allbinary::game::commands::GameCommandsFactory ();
use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::displayable::CanvasStrings ();
use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::form::item::ABCustomGaugeItem ();
use org::allbinary::graphics::paint::NullPaintable ();
use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::graphics::paint::PaintableInterface ();
use org::allbinary::logic::communication::log::PreLogUtil ();
use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::midlet::AllBinaryMidlet ();
use org::allbinary::thread::PathFindingThreadPool ();
use org::allbinary::thread::ThreadPool ();
use org::allbinary::graphics::canvas::transition::progress::ProgressPaintable ();
use org::allbinary::graphics::canvas::transition::progress::ProgressEndListener ();

1;

