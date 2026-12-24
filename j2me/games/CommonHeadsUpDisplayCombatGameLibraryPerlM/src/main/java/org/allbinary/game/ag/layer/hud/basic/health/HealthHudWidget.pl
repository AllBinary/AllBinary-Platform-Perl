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

package org::allbinary::game::ag::layer::hud::basic::health::HealthHudWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud','org::allbinary::graphics::paint::PaintableInterface','org::allbinary::game::health::HealthListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{healthScale} = 0 unless exists $self->{healthScale};
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
    $self->{healthInterface} = undef unless exists $self->{healthInterface};
    $self->{max} = 0 unless exists $self->{max};
    $self->{xArray} = undef unless exists $self->{xArray};
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
    $self->{timeDelayHelper} = ($org::allbinary::time::NoTimeDelayHelper::SINGLETON // java::lang::Object::jstatic('org::allbinary::time::NoTimeDelayHelper', 'SINGLETON'));
    $self->{slowBeatTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1280);
    $self->{mediumBeatTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(640);
    $self->{fastBeatTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(320);
}


sub new {
    my ($class, $animationInterface, $healthInterface, $location, $direction) = @_;
    @{$java::lang::Object::jpre{$class}}{'healthScale', 'max'} = (0, 0); my $self = $class->SUPER::new($location, $direction, 2, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
    _init_fields($self);
        # super(...) made $self above
        $self->{animationInterface} = $animationInterface;
        $self->{healthInterface} = $healthInterface;
        $self->{healthInterface}->addListener($self);
        $self->{healthScale} = (((((int($self->{healthInterface}->getMaxHealth() / 6)) + 1) & 4294967295) ^ 2147483648) - 2147483648);
        $self->onHealthChange();
        $self->{updateMaxWidth} = (((($healthInterface->getMaxHealth() * 16) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{updateMaxHeight} = 16;
        $self->{xArray} = [(0) x (30)];
        $self->update();
    return $self;
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        if (defined($self->{xArray})) {
            for (my $index = 0; $index < scalar(@{$self->{xArray}}); $index++) {
                do { my $ja = $self->{xArray}; my $ji = $index; $ja->[$ji] = (((($self->getX() + ((((($index * 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) };
            }
        }
}


sub setX {
    my ($self, $x) = @_;
    return $self->SUPER::setX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setX');
        $self->SUPER::setX($x);
        $self->update();
}


sub onHealthChange {
    my ($self) = @_;
    return $self->SUPER::onHealthChange(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::onHealthChange');
        $self->{max} = (((((int($self->{healthInterface}->getHealth() / $self->{healthScale})) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{timeDelayHelper} = ($org::allbinary::time::NoTimeDelayHelper::SINGLETON // java::lang::Object::jstatic('org::allbinary::time::NoTimeDelayHelper', 'SINGLETON'));
        if ($self->{max} <= 1 && $self->{healthInterface}->isAlive()) {
            $self->{max} = 1;
            if ((((((0 + $self->{healthScale}) - $self->{healthInterface}->getHealth()) & 4294967295) ^ 2147483648) - 2147483648) > int(((((($self->{healthScale} * 2) & 4294967295) ^ 2147483648) - 2147483648)) / 3)) {
                $self->{timeDelayHelper} = $self->{slowBeatTimeDelayHelper};
            } elsif ((((((0 + $self->{healthScale}) - $self->{healthInterface}->getHealth()) & 4294967295) ^ 2147483648) - 2147483648) > int($self->{healthScale} / 3)) {
                $self->{timeDelayHelper} = $self->{mediumBeatTimeDelayHelper};
            } else {
                $self->{timeDelayHelper} = $self->{fastBeatTimeDelayHelper};
            }
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        for (my $index = 0; $index < $self->{max}; $index++) {
            if ($self->{timeDelayHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
                $self->{animationInterface}->paintXY($graphics, $self->{xArray}->[$index], $self->getY());
            }
        }
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::Animation ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::game::health::Health ();
use org::allbinary::game::health::HealthListenerInterface ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
use org::allbinary::time::NoTimeDelayHelper ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

