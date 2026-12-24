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

package org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{NULL_OUTPUT_STREAM} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::SimpleFileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::SimpleFileUtil'))->nullOutputStream();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self) = @_;
        try {
            my $filePath = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->{INITFILENAME};
            ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->setFilePath(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            if (($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileFactory'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileFactory'))->getInstance()->isFile($filePath)) {
                $self->{logUtil}->putF("Using Existing License File", $self, $self->{commonStrings}->{INIT});
            } else {
                $self->write();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            } else { die $jexception; }}
}


sub write {
    my ($self) = @_;
        my $fileOutputStream = $self->{NULL_OUTPUT_STREAM};
        try {
            my $resourceUtil = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
            my $filePath = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->{INITFILENAME};
            my $inputStream = $resourceUtil->getResourceAsStream($filePath);
            $self->{logUtil}->putF("Writing Default License File", $self, $self->{commonStrings}->{INIT});
            my $fileStreamFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::io::FileStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::FileStreamFactory'))->getInstance();
            $fileOutputStream = $fileStreamFactory->getFileOutputStreamInstance(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, $filePath);
            my $b = 0;
            my $index = 0;
            while (1) {
                $b = $inputStream->read();
                if ($b == -1) {
                    last;
                }
                $fileOutputStream->write($b);
                (++$index > 2147483647 && ($index = -2147483648));
            }
            $self->{logUtil}->putF("Wrote Bytes: " . $index, $self, $self->{commonStrings}->{INIT});
            $fileOutputStream->flush();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            } else { die $jexception; }} finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($fileOutputStream);
        }
}

use java::lang::Object ();
use java::io::InputStream ();
# use java::io::OutputStream ();
# lazy: use org::allbinary::business::init::LicenseInitInfoUtil ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::FileStreamFactory ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::FileFactory ();
# lazy: use org::allbinary::logic::io::file::SimpleFileUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

