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

package org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::ai::BasicAI';

tie our $SOUND, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(433) };

sub _init_fields {
    my ($self) = @_;
    $self->{keyDirection} = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'));
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{firingX} = $self->{displayInfoSingleton}->getLastHalfWidth();
    $self->{firedIndex} = 0;
    $self->{MAX_FIRE} = 28;
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(240);
    $self->{secondaryPlayerQueue} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance();
    $self->{sound} = undef unless exists $self->{sound};
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'keyDirection', 'firingX', 'firedIndex', 'MAX_FIRE'} = (0, 0, 0, 0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{sound} = $hashtable->get($org::allbinary::game::ag::ai::scroller::HorizontalScreenPatrolAI::SOUND);
        if (!defined($self->{sound})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Sound Provided!!");
        }
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        $self->SUPER::processKeyAI($self->{keyDirection});
        if ($self->{timeDelayHelper}->isTimeTNT()) {
            my $layerInterface = $self->getOwnerLayerInterface();
            my $currentOwnerLayerX = $layerInterface->getXP();
            if ($currentOwnerLayerX < ((((-($layerInterface->getWidth())) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $y = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance()->getAbsoluteNextIntAllowZero(50);
                $layerInterface->setPosition((((($self->{displayInfoSingleton}->getLastWidth() + $layerInterface->getWidth() + 50) & 4294967295) ^ 2147483648) - 2147483648), $y, $layerInterface->getZP());
                $self->{firedIndex} = 0;
                $self->{firingX} = (((($self->{displayInfoSingleton}->getLastHalfWidth() + ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance()->getNextInt($self->{displayInfoSingleton}->getLastHalfWidth())) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{secondaryPlayerQueue}->add($self->{sound});
            }
            if ($currentOwnerLayerX < $self->{firingX} && $currentOwnerLayerX > ((((-($layerInterface->getWidth())) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')));
                my $gameLayerManager = $allBinaryLayerManager;
                my $FIRE = do { use integer; ((((($gameLayerManager->getGameInfo()->getCurrentLevel() + 12) & 4294967295) ^ 2147483648) - 2147483648)) >> 2 };
                if ($FIRE > $self->{MAX_FIRE}) {
                    $FIRE = $self->{MAX_FIRE};
                }
                if ($self->{firedIndex} > $FIRE) {
                    $self->{firedIndex} = 0;
                    $self->{firingX} = (-2147483648);
                }
                (++$self->{firedIndex} > 2147483647 && ($self->{firedIndex} = -2147483648));
            }
        }
}


sub nextDirection {
    my ($self) = @_;
    return $self->SUPER::nextDirection(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextDirection');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::audio::PlayerQueue ();
# lazy: use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

