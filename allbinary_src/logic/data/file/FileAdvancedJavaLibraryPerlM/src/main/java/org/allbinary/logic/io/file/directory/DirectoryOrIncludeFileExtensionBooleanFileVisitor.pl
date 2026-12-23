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

package org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor';


sub _init_fields {
    my ($self) = @_;
    $self->{includesString} = undef unless exists $self->{includesString};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of DirectoryOrIncludeFileExtensionBooleanFileVisitor takes " . scalar(@arguments) . " arguments";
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


sub visit_jsig_AbFile {
    my ($self, $file) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::io::file::AbFile'))) && __PACKAGE__->can('SUPER::visit');
        if ($file->isDirectory()) {
            return 1;
        }
        if (!defined($self->{includesString}) || index($file->getAbsolutePath(), $self->{includesString}) >= 0) {
            return $self->SUPER::visit($file);
        } else {
            return 0;
        }
}

sub visit {
return $_[0]->visit_jsig_AbFile(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::logic::io::file::AbFile'));
return $_[0]->visit_jsig_Object(@_[1..$#_]) if @_ == 2;
    return $_[0]->SUPER::visit(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::visit');
    return $_[0]->visit_jsig_AbFile(@_[1..$#_]);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
use org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

