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

package org::allbinary::logic::io::file::FileListFetcher;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::FileListFetcher'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{subDirectory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::SubDirectory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::SubDirectory'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::file::FileListFetcher::instance;
}


sub getFiles_j1 {
    my ($self, $path) = @_;
        try {
            my $files = $self->{subDirectory}->search(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}


sub getFiles_j2_1 {
    my ($self, $path, $includeExtensions) = @_;
        try {
            my $includeExtensionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $size = scalar(@{$includeExtensions});
            for (my $index = 0; $index < $size; $index++) {
                $includeExtensionBasicArrayList->add($includeExtensions->[$index]);
            }
            my $visitorFileFilter = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor'))->new($includeExtensionBasicArrayList));
            my $files = $self->{subDirectory}->search($visitorFileFilter, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}
BEGIN { *getFiles_jsig_String_StringArray = \&getFiles_j2_1; }


sub getFiles_j2_2 {
    my ($self, $path, $includeExtension) = @_;
        try {
            my $includeExtensionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $includeExtensionBasicArrayList->add($includeExtension);
            my $visitorFileFilter = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor'))->new($includeExtensionBasicArrayList));
            my $files = $self->{subDirectory}->search($visitorFileFilter, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}
BEGIN { *getFiles_jsig_String_String = \&getFiles_j2_2; }


sub getFiles_j3 {
    my ($self, $path, $pathIncludes, $includeExtension) = @_;
        try {
            my $includeExtensionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $includeExtensionBasicArrayList->add($includeExtension);
            my $visitorFileFilter = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor'))->new($includeExtensionBasicArrayList, $pathIncludes));
            my $files = $self->{subDirectory}->search($visitorFileFilter, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}

sub getFiles {
    my ($invocant, @arguments) = @_;
    return getFiles_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getFiles_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return getFiles_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method getFiles takes " . scalar(@arguments) . " arguments";
}

sub getFiles_j2 {
    my ($invocant, @arguments) = @_;
    return getFiles_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || ref($arguments[1]) eq 'ARRAY');
    return getFiles_j2_2($invocant, @arguments);
}


sub getTrackedFiles_j2_1 {
    my ($self, $path, $includeExtensions) = @_;
        try {
            my $includeExtensionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $size = scalar(@{$includeExtensions});
            for (my $index = 0; $index < $size; $index++) {
                $includeExtensionBasicArrayList->add($includeExtensions->[$index]);
            }
            my $visitorFileFilter = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'))->new($includeExtensionBasicArrayList));
            my $files = $self->{subDirectory}->search($visitorFileFilter, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}
BEGIN { *getTrackedFiles_jsig_String_StringArray = \&getTrackedFiles_j2_1; }


sub getTrackedFiles_j2_2 {
    my ($self, $path, $includeExtension) = @_;
        try {
            my $includeExtensionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $includeExtensionBasicArrayList->add($includeExtension);
            my $visitorFileFilter = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'))->new($includeExtensionBasicArrayList));
            my $files = $self->{subDirectory}->search($visitorFileFilter, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}
BEGIN { *getTrackedFiles_jsig_String_String = \&getTrackedFiles_j2_2; }

sub getTrackedFiles {
    my ($invocant, @arguments) = @_;
    return getTrackedFiles_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getTrackedFiles takes " . scalar(@arguments) . " arguments";
}

sub getTrackedFiles_j2 {
    my ($invocant, @arguments) = @_;
    return getTrackedFiles_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || ref($arguments[1]) eq 'ARRAY');
    return getTrackedFiles_j2_2($invocant, @arguments);
}


sub getDirectories {
    my ($self, $path) = @_;
        try {
            my $visitorFileFilter = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor'))->new());
            my $files = $self->{subDirectory}->search($visitorFileFilter, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path));
            return $files;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            print("Error: " . ($e // 'null') . "\nMsg: " . (java::lang::Object::jmessage($e) // 'null'), "\n");
            } else { die $jexception; }}
        return undef;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor ();
# lazy: use org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor ();
# lazy: use org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor ();
# lazy: use org::allbinary::logic::io::file::directory::SubDirectory ();
# lazy: use org::allbinary::logic::io::file::filter::VisitorFileFilter ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
use java::lang::System ();

1;

