# Generated Code Do Not Modify

package org::apache::commons::fileupload::FileItemUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::apache::commons::fileupload::FileItemUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{DEFAULT_CHARSET} = "ISO-8859-1";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::apache::commons::fileupload::FileItemUtil::instance;
}


# throws Exception
sub getString_j1_1 {
    my ($self, $byteArray) = @_;
        return pack("C*", @{$byteArray});
}
BEGIN { *getString_jsig_BYTEArray = \&getString_j1_1; }


# throws Exception
sub getString_j1_2 {
    my ($self, $fileItem) = @_;
        return pack("C*", @{$self->getBytes($fileItem)});
}
BEGIN { *getString_jsig_FileItemStream = \&getString_j1_2; }

sub getString {
    my ($invocant, @arguments) = @_;
    return getString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getString takes " . scalar(@arguments) . " arguments";
}

sub getString_j1 {
    my ($invocant, @arguments) = @_;
    return getString_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return getString_j1_2($invocant, @arguments);
}


# throws Exception
sub getBytes {
    my ($self, $fileItem) = @_;
        my $streamUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance();
        my $inputStream = undef;
        my $outputStream = undef;
        try {
            $inputStream = $fileItem->openStream();
            $outputStream = 'java::io::ByteArrayOutputStream'->new();
            if ($fileItem->isFormField()) {
                $self->{logUtil}->putF("FileItemStream FieldName: " . ($fileItem->getFieldName() // 'null'), $self, "write()");
            } else {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Uploaded File FieldName: ");
                $stringBuffer->append($fileItem->getFieldName());
                $stringBuffer->append(" name = ");
                $stringBuffer->append($fileItem->getName());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "write()");
            }
            $outputStream = $streamUtil->get($inputStream, $outputStream, [(0) x (16384)]);
            return $outputStream->toByteArray();
        } catch ($exception) { die $exception; } finally {
            $streamUtil->close($outputStream);
            $streamUtil->close($inputStream);
        }
}


# throws Exception
sub write {
    my ($self, $fileItem, $file) = @_;
        $fileItem->write(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($file));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
use java::io::InputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::AbFileNativeUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

