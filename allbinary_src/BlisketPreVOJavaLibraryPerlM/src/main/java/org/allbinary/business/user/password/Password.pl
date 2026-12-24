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

package org::allbinary::business::user::password::Password;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{password} = undef unless exists $self->{password};
}


sub new {
    my ($class, $password) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{password} = $password;
    return $self;
}


sub set {
    my ($self, $value) = @_;
        $self->{password} = $value;
}


sub get {
    my ($self) = @_;
        return $self->{password};
}


sub isValid {
    my ($self) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            my $valid = 1;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VALIDATION})) {
                $self->{logUtil}->putF("Password: " . ($self->{password} // 'null'), $self, $commonStrings->{IS_VALID});
            }
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($self->{password}, 6, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN'))))) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VALIDATION})) {
                    $self->{logUtil}->putF("Password is invalid", $self, $commonStrings->{IS_VALID});
                }
                $valid = 0;
            }
            return $valid;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VALIDATIONERROR})) {
                $self->{logUtil}->put("Failed to validate form", "Password", $commonStrings->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub getValidationInfo {
    my ($self) = @_;
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($self->{password}, 6, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN'))))) {
            return "Please enter a Password with more than 6 characters.<br />";
        }
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        return $stringUtil->{EMPTY_STRING};
}


sub toVector {
    my ($self, $secret) = @_;
        $self->{password} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($self->{password});
        my $random = 'java::util::Random'->new()->nextInt(($org::allbinary::logic::control::crypt::SuperCrypt::KEYMAX // java::lang::Object::jstatic('org::allbinary::logic::control::crypt::SuperCrypt', 'KEYMAX')));
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add(("" . ($random)));
        $vector->add($secret);
        $vector->add('org::allbinary::logic::control::crypt::SuperCrypt'->new($random)->encrypt($self->{password}));
        return $vector;
}


sub toHashMap {
    my ($self, $secret) = @_;
        $self->{password} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($self->{password});
        my $values = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $random = 'java::util::Random'->new()->nextInt(($org::allbinary::logic::control::crypt::SuperCrypt::KEYMAX // java::lang::Object::jstatic('org::allbinary::logic::control::crypt::SuperCrypt', 'KEYMAX')));
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENCRYPTION}, ("" . ($random)));
        $values->put(($org::allbinary::business::user::UserData::SECRET // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SECRET')), $secret);
        $values->put(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')), 'org::allbinary::logic::control::crypt::SuperCrypt'->new($random)->encrypt($self->{password}));
        return $values;
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Random ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::UserData ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::crypt::SuperCrypt ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

