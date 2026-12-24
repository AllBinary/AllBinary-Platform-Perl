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

package org::allbinary::input::automation::osgi::DesktopBundle;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $DESKTOP_SYMBOLIC_NAME = "org.knopflerfish.bundle.desktop";

sub _init_fields {
    my ($self) = @_;
    $self->{bundle} = undef unless exists $self->{bundle};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $bundleContext = 'bundle::input::automation::InputAutomationBundleActivator'->getBundleContext();
        if (defined($bundleContext)) {
            my $bundleArray = $bundleContext->getBundles();
            for (my $index = 0; $index < scalar(@{$bundleArray}); $index++) {
                my $bundle = $bundleArray->[$index];
                my $symbolicName = $bundle->getSymbolicName();
                if (($symbolicName cmp $org::allbinary::input::automation::osgi::DesktopBundle::DESKTOP_SYMBOLIC_NAME) == 0) {
                    $self->{bundle} = $bundle;
                }
            }
        } else {
            my $textJDialog = ($java::lang::Object::jloaded{'org::allbinary::gui::dialog::BasicTextJDialog'} // java::lang::Object::jload('org::allbinary::gui::dialog::BasicTextJDialog'))->new("BundlContext is Null");
            $textJDialog->setVisible(1);
        }
    return $self;
}


# throws Exception
sub start {
    my ($self) = @_;
        $self->{bundle}->start();
}

use java::lang::Object ();
# use javax::swing::JDialog ();
# lazy: use org::osgi::framework::Bundle ();
# lazy: use org::osgi::framework::BundleContext ();
use bundle::input::automation::InputAutomationBundleActivator ();
# lazy: use org::allbinary::gui::dialog::BasicTextJDialog ();

1;

