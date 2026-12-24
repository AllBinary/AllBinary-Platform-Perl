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

package org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{vector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of ImageTypes takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $nodeList = $node->getChildNodes();
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $childNode = $nodeList->item($index);
            if (($childNode->getNodeName() cmp ($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::TYPE // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'TYPE'))) == 0) {
                my $nextImageTypeString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                $self->getVector()->add(($java::lang::Object::jloaded{'org::allbinary::input::media::image::InputImageType'} // java::lang::Object::jload('org::allbinary::input::media::image::InputImageType'))->getInstance($nextImageTypeString));
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "ImageTypes Unknown Node");
            }
        }
    return $self;
}


sub valueOf {
    my ($class, $anyType) = @_;
        my $imageTypes = 'org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes'->new();
        for (my $index = 0; $index < scalar(@{$anyType}); $index++) {
            my $imageType = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::InputImageType'} // java::lang::Object::jload('org::allbinary::input::media::image::InputImageType'))->getInstance($anyType->[$index]);
            $imageTypes->getVector()->add($imageType);
        }
        return $imageTypes;
}


sub getVector {
    my ($self) = @_;
        return $self->{vector};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $newNode = $document->createElement(($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::TYPES // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'TYPES')));
        my $size = $self->{vector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $imageType = $self->{vector}->get($index);
            $newNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createTextNode($document, ($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::TYPE // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'TYPE')), $imageType->getName()));
        }
        return $newNode;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("ImageTypes: ");
        my $size = $self->{vector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $imageType = $self->{vector}->get($index);
            $stringBuffer->append($imageType->getName());
            if ($index < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                $stringBuffer->append(", ");
            }
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::input::media::image::InputImageType ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData ();

1;

