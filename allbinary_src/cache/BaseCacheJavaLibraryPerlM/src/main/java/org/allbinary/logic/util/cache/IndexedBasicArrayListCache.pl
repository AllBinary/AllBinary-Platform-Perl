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

package org::allbinary::logic::util::cache::IndexedBasicArrayListCache;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::cache::BaseBasicArrayListCache','org::allbinary::logic::util::cache::CacheInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{size} = 0;
    $self->{index} = 0;
}


# throws Exception
sub createCache {
    my ($class, $size) = @_;
        my $indexedBasicArrayListCache = 'org::allbinary::logic::util::cache::IndexedBasicArrayListCache'->new();
        $indexedBasicArrayListCache->init($size);
        return $indexedBasicArrayListCache;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'size', 'index'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub init {
    my ($self, $size) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        if ($self->{size} < $size) {
            $self->{list}->ensureCapacity($size);
            for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{size}; $index--) {
                $self->addDefault();
            }
            $self->{size} = $size;
        }
}


sub getAt {
    my ($self, $index) = @_;
    return $self->SUPER::getAt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getAt');
        return $self->{list}->{objectArray}->[$index];
}


# throws Exception
sub addDefault {
    my ($self) = @_;
    return $self->SUPER::addDefault(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDefault');
}


# throws Exception
sub addObject {
    my ($self, $anyType) = @_;
    return $self->SUPER::addObject(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addObject');
        $self->{list}->add($anyType);
}


# throws Exception
sub add {
    my ($self, $cacheableInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        $self->{list}->add($cacheableInterface);
}


# throws Exception
sub addArray {
    my ($self, $cacheableInterfaces) = @_;
    return $self->SUPER::addArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addArray');
        die java::lang::Throwable::jnew('java::lang::Exception', "No Imple");
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->{index} = 0;
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::string::CommonStrings ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# use jsinterop::annotations::JsProperty ();
use org::allbinary::logic::util::cache::BaseBasicArrayListCache ();
use org::allbinary::logic::util::cache::CacheInterface ();

1;

