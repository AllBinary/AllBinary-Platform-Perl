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

package org::allbinary::game::midlet::SpecialDemoGameMidlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::midlet::DemoGameMidlet';



sub new {
    my ($class, $clientInformationFactory, $licenseLoadingType, $demoSetupFactory, $licenseCheckRunnableFactory) = @_;
    my $self = $class->SUPER::new($clientInformationFactory);
        # super(...) made $self above
    return $self;
}


sub initView {
    my ($self) = @_;
    return $self->SUPER::initView(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initView');
}


sub preInit {
    my ($self) = @_;
    return $self->SUPER::preInit(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::preInit');
        ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil'))->new()->init();
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::system::security::licensing::ClientInformationFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil ();
use org::allbinary::game::midlet::DemoGameMidlet ();

1;

