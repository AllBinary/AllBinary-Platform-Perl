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

package org::allbinary::logic::system::loader::SecuredNativeLibraryHelperWrapper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::system::loader::NativeLibraryHelperWrapper';


sub _init_fields {
    my ($self) = @_;
    $self->{securedNativeLibraryInterface} = undef unless exists $self->{securedNativeLibraryInterface};
}


sub new {
    my ($class, $securedNativeLibraryInterface) = @_;
    my $self = $class->SUPER::new($securedNativeLibraryInterface->getLibraryName());
    _init_fields($self);
        # super(...) made $self above
        $self->{securedNativeLibraryInterface} = $securedNativeLibraryInterface;
    return $self;
}


# throws LicensingException
sub unlock {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::unlock(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::unlock');
        return $self->{securedNativeLibraryInterface}->unlock(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbKeys'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbKeys'))->getInstance()->getKey($abeClientInformation, $self->{securedNativeLibraryInterface}->getName()));
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::system::security::AbKeys ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use org::allbinary::logic::system::loader::NativeLibraryHelperWrapper ();

1;

