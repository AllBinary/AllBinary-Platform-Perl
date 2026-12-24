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

package org::allbinary::business::installer::InitializeCloud;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $CLOUD = "cloud/";
our $CLOUD_UPDATE = "cloudupdate/";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub initialize {
    my ($self, $cloud, $overwriteNewer, $overwriteAll, $current, $total) = @_;
        try {
            if (($java::lang::Object::jloaded{'org::allbinary::logic::io::AbIOSystem'} // java::lang::Object::jload('org::allbinary::logic::io::AbIOSystem'))->getInstance()->isType("com.vobject.appengine.java.io")) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
                $stringBuffer->append($cloud);
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{DATA_PATH});
                my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
                my $realPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
                my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($path);
                my $fileBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance()->search($file, 1);
                my $size = $fileBasicArrayList->size();
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append("Searched: ");
                $stringBuffer->append($path->toFileSystemString());
                $stringBuffer->append(" BasicArrayList: ");
                $stringBuffer->appendint($size);
                my $portion = ((((((((int($size / $total)) & 4294967295) ^ 2147483648) - 2147483648) + 1) & 4294967295) ^ 2147483648) - 2147483648);
                my $start = (((($portion * $current) & 4294967295) ^ 2147483648) - 2147483648);
                my $end = (((($start + $portion) & 4294967295) ^ 2147483648) - 2147483648);
                if ($end > $size) {
                    $end = $size;
                }
                $stringBuffer->append(" Section: ");
                $stringBuffer->appendint($start);
                $stringBuffer->append(" - ");
                $stringBuffer->appendint($end);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "initialize()");
                my $nextFile = undef;
                for (my $index = $start; $index < $end; $index++) {
                    $nextFile = $fileBasicArrayList->get($index);
                    if ($nextFile->isDirectory()) {
                    } else {
                        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->copyToCloud($nextFile, $path, $realPath, $cloud, $overwriteNewer, $overwriteAll);
                    }
                }
                $self->{logUtil}->putF("Copied Files To Cloud", $self, "initialize()");
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Unable to copy installer files into cloud", $self, "initialize()", $e);
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbIOSystem ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

