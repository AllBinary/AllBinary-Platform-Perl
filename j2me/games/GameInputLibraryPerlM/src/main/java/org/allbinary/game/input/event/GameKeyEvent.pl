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

package org::allbinary::game::input::event::GameKeyEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::event::GameKeyEvent'->new(($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT}, -1, -1, -1, -1, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{sourceId} = 0 unless exists $self->{sourceId};
    $self->{repeated} = 0 unless exists $self->{repeated};
    $self->{key} = 0 unless exists $self->{key};
    $self->{gameActionKey} = 0 unless exists $self->{gameActionKey};
    $self->{originalKey} = 0 unless exists $self->{originalKey};
}


sub createEvent {
    my ($class, $anyType, $sourceId, $key) = @_;
        return 'org::allbinary::game::input::event::GameKeyEvent'->new($anyType, $sourceId, 0, 0, $key, 0);
}


sub new {
    my ($class, $anyType, $sourceId, $originalKey, $gameActionKey, $key, $repeated) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
        $self->{sourceId} = $sourceId;
        $self->setOriginalKey($originalKey);
        $self->{key} = $key;
        $self->setGameActionKey($gameActionKey);
        $self->setRepeatEvents($repeated);
    return $self;
}


sub init {
    my ($self, $anyType) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->setSource($anyType);
}


sub setRepeatEvents {
    my ($self, $repeated) = @_;
    return $self->SUPER::setRepeatEvents(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRepeatEvents');
        $self->{repeated} = $repeated;
}


sub hasRepeatEvents {
    my ($self) = @_;
    return $self->SUPER::hasRepeatEvents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hasRepeatEvents');
        return $self->{repeated};
}


sub getKey {
    my ($self) = @_;
    return $self->SUPER::getKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getKey');
        return unpack('l', pack('L', ($self->{key}) & 0xffffffff));
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("\nKey: ");
        $stringBuffer->appendint($self->getKey());
        return java::lang::Object::jstring($stringBuffer);
}


sub getOriginalKey {
    my ($self) = @_;
    return $self->SUPER::getOriginalKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOriginalKey');
        return unpack('l', pack('L', ($self->{originalKey}) & 0xffffffff));
}


sub setOriginalKey {
    my ($self, $originalKey) = @_;
    return $self->SUPER::setOriginalKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOriginalKey');
        $self->{originalKey} = $originalKey;
}


sub getGameActionKey {
    my ($self) = @_;
    return $self->SUPER::getGameActionKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameActionKey');
        return unpack('l', pack('L', ($self->{gameActionKey}) & 0xffffffff));
}


sub setGameActionKey {
    my ($self, $gameActionKey) = @_;
    return $self->SUPER::setGameActionKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGameActionKey');
        $self->{gameActionKey} = $gameActionKey;
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return unpack('l', pack('L', ($self->{sourceId}) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

