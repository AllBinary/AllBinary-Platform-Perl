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

package org::allbinary::input::automation::module::game::HitPointGameObject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::game::MeteredGameObject','org::allbinary::input::automation::module::game::HitPointGameObjectInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{damaged} = 0;
    $self->{closeDeath} = 0;
    $self->{HP_LABEL} = "HP: ";
    $self->{IS_DAMAGED_LABEL} = "isDamaged: ";
    $self->{IS_CLOSE_DEATH_LABEL} = "isCloseDeath: ";
}


sub new {
    my ($class, $bufferedImage, $minX, $maxX, $y) = @_;
    @{$java::lang::Object::jpre{$class}}{'damaged', 'closeDeath'} = (0, 0); my $self = $class->SUPER::new($bufferedImage, $minX, $maxX, $y);
    _init_fields($self);
        # super(...) made $self above
        if (($self->getRatios()->[scalar(@{$bufferedImage}) - 1] // java::lang::Object::jnpe()) < 1.0) {
            $self->setDamaged(1);
        } else {
            $self->setDamaged(0);
        }
        if (($self->getRatios()->[scalar(@{$bufferedImage}) - 1] // java::lang::Object::jnpe()) > 0.25) {
            $self->{closeDeath} = 0;
        } else {
            $self->{closeDeath} = 1;
        }
    return $self;
}


sub isMoreThan {
    my ($self, $aFloat) = @_;
    return $self->SUPER::isMoreThan(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isMoreThan');
        if (($self->getRatios()->[scalar(@{$self->getRatios()}) - 1] // java::lang::Object::jnpe()) > $aFloat) {
            return 1;
        } else {
            return 0;
        }
}


sub isCloseDeath {
    my ($self) = @_;
    return $self->SUPER::isCloseDeath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isCloseDeath');
        return $self->{closeDeath};
}


sub setCloseDeath {
    my ($self, $closeDeath) = @_;
    return $self->SUPER::setCloseDeath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCloseDeath');
        $self->{closeDeath} = $closeDeath;
}


sub isDamaged {
    my ($self) = @_;
    return $self->SUPER::isDamaged(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDamaged');
        return $self->{damaged};
}


sub setDamaged {
    my ($self, $damaged) = @_;
    return $self->SUPER::setDamaged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDamaged');
        $self->{damaged} = $damaged;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{HP_LABEL});
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($self->{IS_DAMAGED_LABEL});
        $stringBuffer->appendboolean($self->isDamaged());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($self->{IS_CLOSE_DEATH_LABEL});
        $stringBuffer->appendboolean($self->isCloseDeath());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::input::automation::module::game::MeteredGameObject ();
use org::allbinary::input::automation::module::game::HitPointGameObjectInterface ();

1;

