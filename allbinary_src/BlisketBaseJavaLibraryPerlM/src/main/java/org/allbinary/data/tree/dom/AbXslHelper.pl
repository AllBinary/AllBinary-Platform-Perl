#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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

package org::allbinary::data::tree::dom::AbXslHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::data::tree::dom::AbXslHelper'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::data::tree::dom::AbXslHelper::instance;
}


# throws Exception
sub translate_j2_1 {
    my ($self, $xslFile, $xmlFile) = @_;
        return $self->translate_jsig_String_String($xslFile->getAbsolutePath(), $xmlFile->getAbsolutePath());
}
BEGIN { *translate_jsig_AbFile_AbFile = \&translate_j2_1; }


# throws Exception
sub translate_j2_2 {
    my ($self, $xslPath, $xmlPath) = @_;
        return $self->translate_jsig_String_String($xslPath->getPath(), $xmlPath->getPath());
}
BEGIN { *translate_jsig_AbPath_AbPath = \&translate_j2_2; }


# throws Exception
sub translate_j2_3 {
    my ($self, $xsltFilePath, $xmlFilePath) = @_;
        try {
            my $outputStream = 'java::io::ByteArrayOutputStream'->new();
            return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::XslHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::XslHelper'))->getInstance()->translate('javax::xml::transform::stream::StreamSource'->new($xsltFilePath), 'javax::xml::transform::stream::StreamSource'->new($xmlFilePath), 'javax::xml::transform::stream::StreamResult'->new($outputStream)));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *translate_jsig_String_String = \&translate_j2_3; }

sub translate {
    my ($invocant, @arguments) = @_;
    return translate_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method translate takes " . scalar(@arguments) . " arguments";
}

sub translate_j2 {
    my ($invocant, @arguments) = @_;
    return translate_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::file::AbFile')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::file::AbFile'));
    return translate_j2_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbPath')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::path::AbPath'));
    return translate_j2_3($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
# use javax::xml::transform::stream::StreamResult ();
# use javax::xml::transform::stream::StreamSource ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::data::tree::dom::XslHelper ();

1;

