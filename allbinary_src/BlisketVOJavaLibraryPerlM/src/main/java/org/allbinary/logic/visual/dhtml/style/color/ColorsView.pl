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

package org::allbinary::logic::visual::dhtml::style::color::ColorsView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonPhoneStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance();
    $self->{HEXRADIX} = 16;
    $self->{MAX} = 255;
    $self->{delta} = 20;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getColorNode {
    my ($self, $document, $redIndex, $greenIndex, $blueIndex) = @_;
        my $hexColorStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if ($redIndex < $self->{HEXRADIX}) {
            $hexColorStringBuffer->append($self->{commonPhoneStrings}->{ZERO});
        }
        $hexColorStringBuffer->append(java::lang::Object::jto_radix($redIndex, $self->{HEXRADIX}));
        if ($greenIndex < $self->{HEXRADIX}) {
            $hexColorStringBuffer->append($self->{commonPhoneStrings}->{ZERO});
        }
        $hexColorStringBuffer->append(java::lang::Object::jto_radix($greenIndex, $self->{HEXRADIX}));
        if ($blueIndex < $self->{HEXRADIX}) {
            $hexColorStringBuffer->append($self->{commonPhoneStrings}->{ZERO});
        }
        $hexColorStringBuffer->append(java::lang::Object::jto_radix($blueIndex, $self->{HEXRADIX}));
        my $colorNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::color::ColorData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::color::ColorData'))->getInstance()->{NAME}, java::lang::Object::jstring($hexColorStringBuffer));
        return $colorNode;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::color::ColorsData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::color::ColorsData'))->getInstance()->{NAME}, "RGB Colors In Hex");
        my $blackNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::color::ColorData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::color::ColorData'))->getInstance()->{NAME}, "000000");
        $node->appendChild($blackNode);
        for (my $index = 0; $index < $self->{MAX}; $index = (((($index + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $hexColorStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if ($index < $self->{HEXRADIX}) {
                $hexColorStringBuffer->append($self->{commonPhoneStrings}->{ZERO});
            }
            $hexColorStringBuffer->append(java::lang::Object::jto_radix($index, $self->{HEXRADIX}));
            if ($index < $self->{HEXRADIX}) {
                $hexColorStringBuffer->append($self->{commonPhoneStrings}->{ZERO});
            }
            $hexColorStringBuffer->append(java::lang::Object::jto_radix($index, $self->{HEXRADIX}));
            if ($index < $self->{HEXRADIX}) {
                $hexColorStringBuffer->append($self->{commonPhoneStrings}->{ZERO});
            }
            $hexColorStringBuffer->append(java::lang::Object::jto_radix($index, $self->{HEXRADIX}));
            my $colorNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::color::ColorData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::color::ColorData'))->getInstance()->{NAME}, java::lang::Object::jstring($hexColorStringBuffer));
            $node->appendChild($colorNode);
        }
        my $whiteNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::color::ColorData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::color::ColorData'))->getInstance()->{NAME}, "FFFFFF");
        $node->appendChild($whiteNode);
        for (my $blueIndex = int($self->{MAX} / 2); $blueIndex < $self->{MAX}; $blueIndex = (((($blueIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
            for (my $greenIndex = 0; $greenIndex < int($self->{MAX} / 2); $greenIndex = (((($greenIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
                for (my $redIndex = 0; $redIndex < int($self->{MAX} / 2); $redIndex = (((($redIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $node->appendChild($self->getColorNode($document, $redIndex, $greenIndex, $blueIndex));
                }
            }
        }
        for (my $redIndex = int($self->{MAX} / 2); $redIndex < $self->{MAX}; $redIndex = (((($redIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
            for (my $greenIndex = 0; $greenIndex < int($self->{MAX} / 2); $greenIndex = (((($greenIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
                for (my $blueIndex = 0; $blueIndex < int($self->{MAX} / 2); $blueIndex = (((($blueIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $node->appendChild($self->getColorNode($document, $redIndex, $greenIndex, $blueIndex));
                }
            }
        }
        for (my $greenIndex = int($self->{MAX} / 2); $greenIndex < $self->{MAX}; $greenIndex = (((($greenIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
            for (my $redIndex = 0; $redIndex < int($self->{MAX} / 2); $redIndex = (((($redIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
                for (my $blueIndex = 0; $blueIndex < int($self->{MAX} / 2); $blueIndex = (((($blueIndex + ($self->{delta})) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $node->appendChild($self->getColorNode($document, $redIndex, $greenIndex, $blueIndex));
                }
            }
        }
        for (my $greenIndex = 0; $greenIndex < $self->{MAX}; $greenIndex = (((($greenIndex + (((((2 * $self->{delta}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) {
            for (my $redIndex = 0; $redIndex < $self->{MAX}; $redIndex = (((($redIndex + (((((2 * $self->{delta}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) {
                for (my $blueIndex = 0; $blueIndex < $self->{MAX}; $blueIndex = (((($blueIndex + (((((2 * $self->{delta}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $node->appendChild($self->getColorNode($document, $redIndex, $greenIndex, $blueIndex));
                }
            }
        }
        return $node;
}

use java::lang::Object ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::visual::dhtml::style::color::ColorData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::color::ColorsData ();

1;

