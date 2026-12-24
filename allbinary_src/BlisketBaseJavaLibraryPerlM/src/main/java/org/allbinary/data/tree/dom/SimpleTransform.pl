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

package org::allbinary::data::tree::dom::SimpleTransform;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{xsltFilePath} = undef unless exists $self->{xsltFilePath};
    $self->{dataFilePath} = undef unless exists $self->{dataFilePath};
}


sub new {
    my ($class, $xsltFilePath, $dataFilePath) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{xsltFilePath} = $xsltFilePath;
        $self->{dataFilePath} = $dataFilePath;
    return $self;
}


# throws Exception
sub transform {
    my ($self) = @_;
        my $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($self->{xsltFilePath}));
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($self->{dataFilePath})));
        my $result = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::XslHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::XslHelper'))->getInstance()->translate('javax::xml::transform::stream::StreamSource'->new($inputStream), 'javax::xml::transform::stream::StreamSource'->new('java::io::StringBufferInputStream'->new(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document))));
        return $result;
}

use java::lang::Object ();
# use java::io::StringBufferInputStream ();
# use javax::xml::transform::stream::StreamSource ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::io::AbFileLocalInputStream ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::data::tree::dom::XslHelper ();

1;

