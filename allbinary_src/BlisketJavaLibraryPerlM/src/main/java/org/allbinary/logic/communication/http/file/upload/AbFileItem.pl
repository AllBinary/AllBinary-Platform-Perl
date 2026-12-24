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

package org::allbinary::logic::communication::http::file::upload::AbFileItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::apache::commons::fileupload::FileItem';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{fieldName} = undef unless exists $self->{fieldName};
    $self->{byteArray} = undef unless exists $self->{byteArray};
}


sub new {
    my ($class, $name, $fieldName, $byteArray) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{fieldName} = $fieldName;
        $self->{byteArray} = $byteArray;
    return $self;
}


# throws IOException
sub getInputStream {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::io::IOException', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub getContentType {
    my ($self) = @_;
        return undef;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub isInMemory {
    my ($self) = @_;
        return 1;
}


sub getSize {
    my ($self) = @_;
        return scalar(@{$self->{byteArray}});
}


sub get {
    my ($self) = @_;
        return $self->{byteArray};
}


# throws UnsupportedEncodingException
sub getString_j1 {
    my ($self, $encoding) = @_;
        return pack("C*", @{$self->{byteArray}});
}


sub getString_j0 {
    my ($self) = @_;
        try {
            return ($java::lang::Object::jloaded{'org::apache::commons::fileupload::FileItemUtil'} // java::lang::Object::jload('org::apache::commons::fileupload::FileItemUtil'))->getInstance()->getString($self->{byteArray});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getString", $e);
            }
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            } else { die $jexception; }}
}

sub getString {
    my ($invocant, @arguments) = @_;
    return getString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getString_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method getString takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub write_j1_1 {
    my ($self, $file) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}
BEGIN { *write_jsig_File = \&write_j1_1; }


# throws Exception
sub write_j1_2 {
    my ($self, $file) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}
BEGIN { *write_jsig_AbFile = \&write_j1_2; }

sub write {
    my ($invocant, @arguments) = @_;
    return write_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method write takes " . scalar(@arguments) . " arguments";
}

sub write_j1 {
    my ($invocant, @arguments) = @_;
    return write_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return write_j1_2($invocant, @arguments);
}


sub delete {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{commonStrings}->{NOT_IMPLEMENTED}, "delete()");
}


sub getFieldName {
    my ($self) = @_;
        return $self->{fieldName};
}


sub setFieldName {
    my ($self, $name) = @_;
        $self->{fieldName} = $name;
}


sub isFormField {
    my ($self) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{fieldName})) {
            return 0;
        } else {
            return 1;
        }
}


sub setFormField {
    my ($self, $state) = @_;
}


# throws IOException
sub getOutputStream {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::io::IOException', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub getHeaders {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub setHeaders {
    my ($self, $fih) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException', $self->{commonStrings}->{NOT_IMPLEMENTED});
}

use java::lang::Object ();
use java::io::File ();
# use java::io::IOException ();
use java::io::InputStream ();
# use java::io::OutputStream ();
# use java::io::UnsupportedEncodingException ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::apache::commons::fileupload::FileItem ();
# lazy: use org::apache::commons::fileupload::FileItemHeaders ();
# lazy: use org::apache::commons::fileupload::FileItemUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

