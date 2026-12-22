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

#implements
package org::allbinary::globals::AppUrlGlobals;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::globals::UrlGlobalsInterface';

tie our $NULL_APP_URL_GLOBALS, 'java::lang::LazyStatic', sub { 'org::allbinary::globals::AppUrlGlobals'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{path} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub isTestingMode {
    my ($self) = @_;
    return $self->SUPER::isTestingMode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isTestingMode');
        return 0;
}


sub getWebappPath {
    my ($self) = @_;
    return $self->SUPER::getWebappPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWebappPath');
        return $self->{path};
}


sub setWebappPath {
    my ($self, $path) = @_;
    return $self->SUPER::setWebappPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWebappPath');
        $self->{path} = $path;
        if (!(((substr($self->{path}, -length("\\")) eq "\\") || (substr($self->{path}, -length("/")) eq "/")))) {
            $self->{path} = ($self->{path} // 'null') . "\\";
        }
}


sub getTestHtmlPath {
    my ($self) = @_;
    return $self->SUPER::getTestHtmlPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHtmlPath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


# throws Exception
sub getMainPath {
    my ($self) = @_;
    return $self->SUPER::getMainPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMainPath');
        return $self->{path};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::globals::UrlGlobalsInterface ();

1;

