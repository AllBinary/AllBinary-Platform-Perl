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

package org::allbinary::logic::system::security::licensing::AbeClientLicense;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object','org::allbinary::logic::system::security::licensing::AbeLicenseInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{hashtable} = undef unless exists $self->{hashtable};
    $self->{id} = undef unless exists $self->{id};
    $self->{servers} = undef unless exists $self->{servers};
    $self->{special} = undef unless exists $self->{special};
    $self->{licenseType} = undef unless exists $self->{licenseType};
}


sub new {
    my ($class, $hashtable) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        my $abeClientInformationData = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeClientInformationData'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeClientInformationData'))->getInstance();
        my $keyValue = $hashtable->get($abeClientInformationData->{KEY});
        if (defined($keyValue)) {
            if ((defined($keyValue) && !ref($keyValue))) {
                $self->{hashtable}->put($abeClientInformationData->{KEY}, $keyValue);
            }
        }
        $self->{id} = $hashtable->get($abeClientInformationData->{LICENSEID});
        my $vector = $hashtable->get($abeClientInformationData->{LICENSESERVERS});
        $self->{servers} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            $self->{servers}->add($vector->get($index));
        }
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $self->setSpecial($stringUtil->getNonNull($hashtable->get($abeClientInformationData->{SPECIAL})));
        my $licenseTypeString = $stringUtil->getNonNull($hashtable->get($abeClientInformationData->{LICENSE_TYPE}));
        $self->{licenseType} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicenseTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicenseTypeFactory'))->getInstance()->getInstance($licenseTypeString);
    return $self;
}


sub hasRequiredKeys {
    my ($class, $resultHashtable) = @_;
        my $abeClientInformationData = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeClientInformationData'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeClientInformationData'))->getInstance();
        if ($resultHashtable->containsKey($abeClientInformationData->{LICENSEID}) && $resultHashtable->containsKey($abeClientInformationData->{LICENSESERVERS}) && $resultHashtable->containsKey($abeClientInformationData->{KEY}) && $resultHashtable->containsKey($abeClientInformationData->{LICENSE_TYPE})) {
            return 1;
        } else {
            return 0;
        }
}


sub hasKey {
    my ($self) = @_;
        return $self->isValid();
}


sub getKey {
    my ($self, $keyName) = @_;
        return $self->{hashtable}->get($keyName);
}


sub getLicenseId {
    my ($self) = @_;
        return $self->{id};
}


sub getServers {
    my ($self) = @_;
        return $self->{servers};
}


sub isValid {
    my ($self) = @_;
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isEmpty($self->getKey(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeClientInformationData'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeClientInformationData'))->getInstance()->{KEY})))) {
            return 1;
        }
        return 0;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $BREAK = "<br/>";
        $stringBuffer->append("License Id: ");
        $stringBuffer->append($self->getLicenseId());
        $stringBuffer->append($BREAK);
        $stringBuffer->append("Is Valid: ");
        $stringBuffer->appendboolean($self->isValid());
        $stringBuffer->append($BREAK);
        $stringBuffer->append("Keys: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{hashtable}));
        $stringBuffer->append($BREAK);
        my $serverVector = $self->getServers();
        my $size = $serverVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $nextServerString = $serverVector->get($index);
            $stringBuffer->append("Server: ");
            $stringBuffer->append($nextServerString);
            $stringBuffer->append($BREAK);
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub setSpecial {
    my ($self, $special) = @_;
        $self->{special} = $special;
}


sub getSpecial {
    my ($self) = @_;
        return $self->{special};
}


sub getLicenseType {
    my ($self) = @_;
        return $self->{licenseType};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::logic::system::security::licensing::AbeLicenseInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationData ();
# lazy: use org::allbinary::logic::system::security::licensing::LicenseTypeFactory ();

1;

