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

package org::allbinary::logic::io::DataOutputStreamFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::DataOutputStreamFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::io::DataOutputStreamFactory::instance;
}


# throws Exception
sub getInstanceForAbFile {
    my ($self, $file) = @_;
        my $idFileOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->createFromAbFile($file);
        my $idOutData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbDataOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbDataOutputStream'))->new($idFileOutputStream);
        return $idOutData;
}


# throws Exception
sub getInstance_j2 {
    my ($self, $filePath, $fileName) = @_;
        my $fileStreamFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::io::FileStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::FileStreamFactory'))->getInstance();
        my $fileOutputStream = $fileStreamFactory->getFileOutputStreamInstance($filePath, $fileName);
        my $idOutData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbDataOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbDataOutputStream'))->new($fileOutputStream);
        return $idOutData;
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::FileStreamFactory ();

1;

