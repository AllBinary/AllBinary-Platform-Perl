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

package org::allbinary::logic::system::security::licensing::MobileClientInformation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::system::security::licensing::AbeClientInformation';

our $DESC = "Mobile";
tie our $ANDROID_DESC, 'java::lang::LazyStatic', sub { "Android" . ($org::allbinary::logic::system::security::licensing::MobileClientInformation::DESC // 'null') };


sub new {
    my ($class, $name, $version, $specialName, $shortName) = @_;
    my $self = $class->SUPER::new($name, $version, java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($specialName)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil'))->getInstance()->get())), $shortName);
        # super(...) made $self above
        my $string = $self->getSpecialName();
        my $number = ((length($string) - 1) >= 0 && (length($string) - 1) <= length($string) ? substr($string, (length($string) - 1)) : java::lang::Object::jsubstring($string, (length($string) - 1)));
        if (!defined('Integer'->getInteger($number))) {
            $self->setHardSale(0);
        }
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        if ($self->isHardSale()) {
            $self->{logUtil}->putF("Use Hard Coded Selling", $self, $commonStrings->{CONSTRUCTOR});
        } else {
            $self->{logUtil}->putF("Don't Use Hard Coded Selling", $self, $commonStrings->{CONSTRUCTOR});
        }
    return $self;
}


sub toHashtable {
    my ($self) = @_;
    return $self->SUPER::toHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashtable');
        my $hashtable = $self->SUPER::toHashtable();
        my $registrationConfiguration = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'))->getInstance();
        $hashtable->put($registrationConfiguration->{NAME}, $registrationConfiguration->getRegistrationCode());
        return $hashtable;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::logic::system::security::licensing::AbeClientInformation ();
# lazy: use org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil ();

1;

