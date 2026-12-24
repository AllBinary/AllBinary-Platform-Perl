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

package org::allbinary::game::displayable::canvas::PreGameLockablePaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::LockablePaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{halfWidth} = 0 unless exists $self->{halfWidth};
    $self->{paintableForm} = undef unless exists $self->{paintableForm};
}


sub new {
    my ($class, $paintableForm, $lockedIndex) = @_;
    @{$java::lang::Object::jpre{$class}}{'halfWidth'} = (0); my $self = $class->SUPER::new($lockedIndex);
    _init_fields($self);
        # super(...) made $self above
        $self->{paintableForm} = $paintableForm;
        $self->{halfWidth} = int(($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->getWithKey(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedResources'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedResources'))->getInstance()->{LOCKED_DEMO_GAME_FEATURE_RESOURCE})->getWidth() / 2);
    return $self;
}


sub paint {
    my ($self, $graphics, $currentIndex, $x, $y) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paint');
        if (($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedUtil'))->getInstance()->isLocked() && $self->getPaintableForm()->getSelectedIndex() >= $self->getLockedIndex()) {
            $self->getAnimation()->paintXY($graphics, (((($self->getPaintableForm()->getDx() - $self->{halfWidth}) & 4294967295) ^ 2147483648) - 2147483648), (((($self->getPaintableForm()->getDy() + 34) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub getPaintableForm {
    my ($self) = @_;
    return $self->SUPER::getPaintableForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaintableForm');
        return $self->{paintableForm};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedResources ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedUtil ();
use org::allbinary::graphics::form::LockablePaintable ();
# lazy: use org::allbinary::graphics::form::ScrollCurrentSelectionForm ();

1;

