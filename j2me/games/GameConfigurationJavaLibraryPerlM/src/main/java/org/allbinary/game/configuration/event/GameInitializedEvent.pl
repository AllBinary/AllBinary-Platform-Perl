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

package org::allbinary::game::configuration::event::GameInitializedEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{resourceLoadingLevel} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance()->{LEVEL};
    $self->{level} = 0 unless exists $self->{level};
}


sub new {
    my ($class, $anyType) = @_;
    @{$java::lang::Object::jpre{$class}}{'level'} = (0); my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setLevel {
    my ($self, $level) = @_;
    return $self->SUPER::setLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLevel');
        $self->{level} = $level;
        $self->{resourceLoadingLevel} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance()->{LEVEL};
}


sub getLevel {
    my ($self) = @_;
    return $self->SUPER::getLevel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLevel');
        return $self->{level};
}


sub setResourceLoadingLevel {
    my ($self, $resourceLoadingLevel) = @_;
    return $self->SUPER::setResourceLoadingLevel(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::resource::ResourceLoadingLevel'))) && __PACKAGE__->can('SUPER::setResourceLoadingLevel');
        $self->{resourceLoadingLevel} = $resourceLoadingLevel;
        $self->{level} = $self->{resourceLoadingLevel}->getLevel();
}


sub getResourceLoadingLevel {
    my ($self) = @_;
    return $self->SUPER::getResourceLoadingLevel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getResourceLoadingLevel');
        return $self->{resourceLoadingLevel};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevel ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

