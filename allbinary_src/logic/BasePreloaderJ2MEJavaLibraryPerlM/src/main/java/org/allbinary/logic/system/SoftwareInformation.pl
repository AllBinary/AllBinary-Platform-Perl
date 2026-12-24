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

package org::allbinary::logic::system::SoftwareInformation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{shortName} = undef unless exists $self->{shortName};
    $self->{version} = undef unless exists $self->{version};
}


sub new {
    my ($class, $name, $version, $shortName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{version} = $version;
        $self->{shortName} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($shortName)->append(($java::lang::Object::jloaded{'org::allbinary::KotlinUtil'} // java::lang::Object::jload('org::allbinary::KotlinUtil'))->getShortName()));
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getVersion {
    my ($self) = @_;
        return $self->{version};
}


sub toShortString {
    my ($self) = @_;
        return $self->{shortName};
}


sub toString {
    my ($self) = @_;
        my $NAME = "Name: ";
        my $VERSION = "Version: ";
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($NAME);
        $stringBuffer->append($self->getName());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($VERSION);
        $stringBuffer->append($self->getVersion());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::KotlinUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

