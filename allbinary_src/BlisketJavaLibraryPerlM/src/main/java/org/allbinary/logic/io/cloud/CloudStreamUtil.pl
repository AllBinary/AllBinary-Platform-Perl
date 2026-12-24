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

package org::allbinary::logic::io::CloudStreamUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::CloudStreamUtil'->new() };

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


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::CloudStreamUtil::instance;
}


# throws Exception
sub getFile {
    my ($self, $file) = @_;
        my $inputStream = java::lang::Object::jstatic('org::allbinary::logic::io::CloudStreamUtil', 'AbFileInputStream')->createFromAbFile($file);
        my $available = $inputStream->available();
        if ($available > 0) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Cloud File Bytes: " . $available, $self, "processRequest()");
            }
        }
        return $inputStream;
}


# throws Exception
sub getFileAnyWhere {
    my ($self, $file) = @_;
        my $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file);
        my $available = $inputStream->available();
        if ($available > 0) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Local File Bytes: " . $available, $self, "processRequest()");
            }
        } else {
            $inputStream = java::lang::Object::jstatic('org::allbinary::logic::io::CloudStreamUtil', 'AbFileInputStream')->createFromAbFile($file);
            $available = $inputStream->available();
            if ($available > 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                    $self->{logUtil}->putF("Cloud File Bytes: " . $available, $self, "processRequest()");
                }
            }
        }
        return $inputStream;
}


# throws Exception
sub getFileLocal {
    my ($self, $file) = @_;
        my $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file);
        my $available = $inputStream->available();
        if ($available > 0) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Local File Bytes: " . $available, $self, "processRequest()");
            }
        }
        return $inputStream;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

