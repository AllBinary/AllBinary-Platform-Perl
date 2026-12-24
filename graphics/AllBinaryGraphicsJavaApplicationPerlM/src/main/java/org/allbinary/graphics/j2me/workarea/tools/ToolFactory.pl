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

package org::allbinary::graphics::j2me::workarea::tools::ToolFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{selectedTool} = undef;
    $self->{tool} = undef;
    $self->{SELECTED_LABEL} = "Selected: ";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::ToolFactory::instance;
}


sub setSelectedTool {
    my ($self, $tool) = @_;
        try {
            ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus(($self->{SELECTED_LABEL} // 'null') . ($tool // 'null'));
            $self->{tool} = $tool;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "setSelectionTool", $e);
            } else { die $jexception; }}
}


sub getSelectedToolFactory {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Tool In Use: " . ($self->{tool} // 'null'));
        if (defined($self->{tool})) {
            $self->{selectedTool} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory'))->getInstance()->getInstance_jsig_String($self->{tool});
            $self->{logUtil}->putF("New Tool: " . ($self->{selectedTool} // 'null'), $self, "getSelectedToolFactory");
            return $self->{selectedTool};
        } else {
            return undef;
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::j2me::StatusFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory ();

1;

