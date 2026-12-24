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

package org::allbinary::bundle::logic::system::loader::CryptService;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{abCryptUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbCryptUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbCryptUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::globals::Globals'} // java::lang::Object::jload('org::allbinary::globals::Globals'))->getInstance()->init(ref($self)->getClassLoader(), "./");
        $self->{logUtil}->putF("Set Globals: " . (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub getDecryptedInputStream {
    my ($self, $abeClientInformation, $name, $inputStream) = @_;
        try {
            my $key = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbKeys'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbKeys'))->getInstance()->getKey($abeClientInformation, $name);
            my $decrypted = $self->{abCryptUtil}->decrypt($inputStream, $key);
            return 'java::io::ByteArrayInputStream'->new($decrypted);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            $self->showLicenseDialog($abeClientInformation, $e);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->showLicenseDialog($abeClientInformation, $e);
            } else { die $jexception; }}
        return undef;
}


sub showLicenseDialog {
    my ($self, $abeClientInformation, $e) = @_;
        try {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            my $basicTextJDialog = ($java::lang::Object::jloaded{'org::allbinary::gui::dialog::BasicTextJDialog'} // java::lang::Object::jload('org::allbinary::gui::dialog::BasicTextJDialog'))->new(java::lang::Object::jmessage($e));
            try {
                my $abeLicenseInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory'))->getInstance()->getLicenseInstance($abeClientInformation);
                if (!java::lang::Object::jsame($abeLicenseInterface, ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeNoLicense'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeNoLicense'))->getInstance())
            ) {
                    if ($abeLicenseInterface->isValid()) {
                        $basicTextJDialog->setText("Subscription Invalid");
                    }
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e2 = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e2);
                } else { die $jexception; }
        }
            $basicTextJDialog->addCloseListener(($java::lang::Object::jloaded{'org::allbinary::gui::dialog::ExitCloseListener'} // java::lang::Object::jload('org::allbinary::gui::dialog::ExitCloseListener'))->new());
            $basicTextJDialog->setVisible(1);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e3 = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e3);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::InputStream ();
# lazy: use org::allbinary::globals::Globals ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::gui::dialog::BasicTextJDialog ();
# lazy: use org::allbinary::gui::dialog::ExitCloseListener ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::AbCryptUtil ();
# lazy: use org::allbinary::logic::system::security::AbKeys ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeLicenseInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeNoLicense ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

