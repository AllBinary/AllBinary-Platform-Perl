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
    $self->{GAUGE_PAINTABLE} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressPaintable'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressPaintable'))->new($self);
    $self->{maxValue} = 100.0;
    $self->{gauge} = undef unless exists $self->{gauge};
    $self->{TEXT} = $self->{commonStrings}->{LOADING};
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{allbinaryMidlet} = ($java::lang::Object::jloaded{'org::allbinary::midlet::AllBinaryMidlet'} // java::lang::Object::jload('org::allbinary::midlet::AllBinaryMidlet'))->getNullInstance();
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
            $self->{pathFindingThreadPool} = ($java::lang::Object::jloaded{'org::allbinary::thread::PathFindingThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PathFindingThreadPool'))->getInstance();
        }
        }
        my $anonymous = 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866'->can('new') ? 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866'->new() : bless({}, 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::AnonymousN66866'); $anonymous->_init_anonymous_fields(); $anonymous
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
    @{$java::lang::Object::jpre{$class}}{'hasPainted', 'maxValue', 'value', 'background', 'inProgress'} = (0, 0.0, 0.0, 0, 0); my $self = $class->SUPER::new(($javax::microedition::lcdui::NullCommandListener::NULL_COMMAND_LISTENER // java::lang::Object::jstatic('javax::microedition::lcdui::NullCommandListener', 'NULL_COMMAND_LISTENER')), ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{EMPTY_CHILD_NAME_LIST}, 0);
    _init_fields($self);
        # super(...) made $self above
        $self->{backgroundBasicColor} = $backgroundBasicColor;
        $self->{gauge} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::ABCustomGaugeItem'} // java::lang::Object::jload('org::allbinary::graphics::form::item::ABCustomGaugeItem'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, java::lang::Object::jd2i($self->{maxValue}), 0, $backgroundBasicColor, $foregroundBasicColor);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{gauge}->setHeight((((($font->getHeight() + 2) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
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
        $self->{allbinaryMidlet}->commandAction(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{SHOW_GAME_CANVAS}, ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')));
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
        $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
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
        $self->setText(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($text)->append(("" . (($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt($index))))));
        $self->{gauge}->setValue($self->{gauge}->getValue() + do { my $jl = $self->getMaxValue(); my $jr = $value; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
}


sub addPortion {
    my ($self, $value, $text, $index) = @_;
    return $self->SUPER::addPortion(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addPortion');
        $self->setText(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($text)->append(("" . (($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt($index))))));
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{text}, $self, $self->{ADD_PORTION});
        $self->{gauge}->setValue($self->{gauge}->getValue() + do { my $jl = $self->getMaxValue(); my $jr = $value; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
}


sub addNormalPortion {
    my ($self, $value, $text) = @_;
    return $self->SUPER::addNormalPortion(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addNormalPortion');
        if (($self->{text} // "\x{110000}") ne ($text // "\x{110000}")) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($text, $self, $self->{ADD_PORTION});
        }
        $self->setText($text);
        $self->{gauge}->setValue($self->{gauge}->getValue() + do { my $jl = $self->getMaxValue(); my $jr = $value; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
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
        $graphics->setColor(int($self->{backgroundBasicColor} // java::lang::Object::jnpe()));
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
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::NullCanvas ();
use javax::microedition::lcdui::NullCommandListener ();
use org::allbinary::canvas::Processor ();
use org::allbinary::canvas::RunnableCanvas ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::graphics::form::item::ABCustomGaugeItem ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::midlet::AllBinaryMidlet ();
# lazy: use org::allbinary::thread::PathFindingThreadPool ();
# lazy: use org::allbinary::thread::ThreadPool ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressPaintable ();
use org::allbinary::graphics::canvas::transition::progress::ProgressEndListener ();

1;

