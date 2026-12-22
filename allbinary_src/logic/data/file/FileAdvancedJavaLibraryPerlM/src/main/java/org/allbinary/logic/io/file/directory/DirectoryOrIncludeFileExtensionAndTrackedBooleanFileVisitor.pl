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

package org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor';


sub _init_fields {
    my ($self) = @_;
    $self->{trackedStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::TrackedStrings'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::TrackedStrings'))->getInstance();
    $self->{gitProcessHelper} = ($java::lang::Object::jloaded{'org::allbinary::java::runtime::process::git::GitProcessHelper'} // java::lang::Object::jload('org::allbinary::java::runtime::process::git::GitProcessHelper'))->getInstance();
    $self->{includesString} = undef unless exists $self->{includesString};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $filterStringBasicArrayList) = @_;
    my $self = $class->SUPER::new($filterStringBasicArrayList);
    _init_fields($self);
        # super(...) made $self above
        $self->{includesString} = undef;
    return $self;
}


sub _new2 {
    my ($class, $filterStringBasicArrayList, $includesString) = @_;
    my $self = $class->SUPER::new($filterStringBasicArrayList);
    _init_fields($self);
        # super(...) made $self above
        $self->{includesString} = $includesString;
    return $self;
}


sub visit_j1 {
    my ($self, $file) = @_;
        if ($file->isDirectory()) {
            return 1;
        }
        if (!defined($self->{includesString}) || $file->getAbsolutePath()->indexOf($self->{includesString}) >= 0) {
            return $self->SUPER::visit($file);
        } else {
            return 0;
        }
}


sub visit_j2 {
    my ($self, $file, $fileNameString) = @_;
        my $filePath = $file->getPath();
        if ($self->SUPER::visit($file, $fileNameString)) {
            if (!(((index($filePath, $self->{trackedStrings}->{APPLICATION}) >= 0) || (index($filePath, $self->{trackedStrings}->{APP}) >= 0) || (index($filePath, $self->{trackedStrings}->{HTML_TEMP}) >= 0)))) {
                if (!(((index($filePath, $self->{trackedStrings}->{TARGET_PATH_WINDOWS}) >= 0) || (index($filePath, $self->{trackedStrings}->{TARGET_PATH_UNIX}) >= 0)))) {
                    if ($self->{gitProcessHelper}->isTracked($file)) {
                        return 1;
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return 0;
}

sub visit {
    my ($invocant, @arguments) = @_;
    return visit_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return visit_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::visit(@arguments) if __PACKAGE__->can('SUPER::visit');
    die "No method visit takes " . scalar(@arguments) . " arguments";
}


sub main {
    my ($class, $args) = @_;
        my $commonFileStrings = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::CommonDataFileStrings'} // java::lang::Object::jload('org::allbinary::logic::io::file::CommonDataFileStrings'))->getInstance();
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $list->add($commonFileStrings->{JAVA});
        my $filePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java";
        my $result = 'org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor'->new($list)->visit(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromRawPath($filePath));
        print(($filePath // 'null') . " is Tracked: " . ($result ? "true" : "false"), "\n");
}

use java::lang::Object ();
# lazy: use org::allbinary::java::runtime::process::git::GitProcessHelper ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::CommonDataFileStrings ();
use org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::io::file::directory::TrackedStrings ();
use java::lang::System ();

1;

