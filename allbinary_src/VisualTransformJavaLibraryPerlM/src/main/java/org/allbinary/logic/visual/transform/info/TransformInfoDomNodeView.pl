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

package org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfoDomNode','org::allbinary::data::tree::dom::DomNodeInterface';


sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of TransformInfoDomNodeView takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && !ref($arguments[1]);
    return _new2_2($class, @arguments);
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface'));
    return _new1_2($class, @arguments);
}


sub _new2_1 {
    my ($class, $transformInfoInterface, $mapping) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, $mapping);
        # super(...) made $self above
    return $self;
}


sub _new1_1 {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
        # super(...) made $self above
    return $self;
}


sub _new2_2 {
    my ($class, $name, $mappedName) = @_;
    my $self = $class->SUPER::new($name, $mappedName);
        # super(...) made $self above
    return $self;
}


sub _new1_2 {
    my ($class, $name) = @_;
    my $self = $class->SUPER::new($name, undef);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        my $subViewNode = $document->createElement($transformInfoData->{NAME});
        my $viewNameAttr = $document->createAttribute($transformInfoData->{NAME});
        $viewNameAttr->setValue($self->getTransformInfoInterface()->getName());
        my $componentNodeAttributes = $subViewNode->getAttributes();
        $componentNodeAttributes->setNamedItem($viewNameAttr);
        if (defined($self->getMappedName())) {
            my $mappedNameAttr = $document->createAttribute($transformInfoData->{MAPPED});
            $mappedNameAttr->setValue($self->getMappedName());
            $componentNodeAttributes->setNamedItem($mappedNameAttr);
        }
        return $subViewNode;
}

use java::lang::Object ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::w3c::dom::Attr ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::NamedNodeMap ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::logic::visual::transform::info::TransformInfoDomNode ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();

1;

