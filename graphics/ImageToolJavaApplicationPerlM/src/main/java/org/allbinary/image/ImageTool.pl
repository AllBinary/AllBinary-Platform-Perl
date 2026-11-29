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

package org::allbinary::image::ImageTool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub main {
    my ($class, $args) = @_;
        'java::awt::EventQueue'->invokeLater(do {
            package org::allbinary::image::ImageTool::AnonymousN65809 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
                my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
                try {
                    $logUtil->putF($commonStrings->{START}, $self, $commonStrings->{RUN});
                    'org::allbinary::image::gui::ImageToolJFrame'->new()->setVisible(1);
                } catch ($e) {
                    $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::ImageTool::AnonymousN65809'->can('new') ? 'org::allbinary::image::ImageTool::AnonymousN65809'->new() : bless({}, 'org::allbinary::image::ImageTool::AnonymousN65809'); $anonymous
        });
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
use org::allbinary::image::gui::ImageToolJFrame ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::string::CommonStrings ();
# use java::awt::EventQueue ();

1;

