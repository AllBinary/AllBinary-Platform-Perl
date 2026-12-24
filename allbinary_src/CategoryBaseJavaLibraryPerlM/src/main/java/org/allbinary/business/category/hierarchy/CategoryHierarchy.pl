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

package org::allbinary::business::category::hierarchy::CategoryHierarchy;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::category::hierarchy::CategoryHierarchyInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{rootCategoryInterface} = undef unless exists $self->{rootCategoryInterface};
    $self->{parentCategoryInterface} = undef unless exists $self->{parentCategoryInterface};
    $self->{level} = 0 unless exists $self->{level};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of CategoryHierarchy takes " . scalar(@arguments) . " arguments";
}

sub _new3 {
    my ($class, @arguments) = @_;
    return _new3_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::category::CategoryInterface')) && !ref($arguments[2]);
    return _new3_2($class, @arguments);
}


sub _new2 {
    my ($class, $rootCategoryInterface, $parentCategoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{level} = 0;
        $self->setRoot($rootCategoryInterface);
        $self->setParent($parentCategoryInterface);
    return $self;
}


sub _new3_1 {
    my ($class, $rootCategoryInterface, $parentCategoryInterface, $level) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{level} = $level;
        $self->setRoot($rootCategoryInterface);
        $self->setParent($parentCategoryInterface);
    return $self;
}


sub _new3_2 {
    my ($class, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $levelString = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($categoryPropertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{LEVEL}));
        $self->{level} = int(("" . ($levelString)) // java::lang::Object::jnpe());
        $self->setRoot($rootCategoryInterface);
        $self->setParent($parentCategoryInterface);
    return $self;
}


sub getLevel {
    my ($self) = @_;
        return $self->{level};
}


sub getLevelString {
    my ($self) = @_;
        return ("" . ($self->{level}));
}


sub setLevel {
    my ($self, $level) = @_;
        $self->{level} = $level;
}


sub setParent {
    my ($self, $categoryInterface) = @_;
        $self->{parentCategoryInterface} = $categoryInterface;
}


sub setRoot {
    my ($self, $categoryInterface) = @_;
        $self->{rootCategoryInterface} = $categoryInterface;
}


sub getRoot {
    my ($self) = @_;
        return $self->{rootCategoryInterface};
}


sub getParent {
    my ($self) = @_;
        return $self->{parentCategoryInterface};
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::business::category::hierarchy::CategoryHierarchyInterface ();

1;

