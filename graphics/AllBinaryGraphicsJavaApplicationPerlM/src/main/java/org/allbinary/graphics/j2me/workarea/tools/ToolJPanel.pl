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

package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{arcJButton} = undef unless exists $self->{arcJButton};
    $self->{charJButton} = undef unless exists $self->{charJButton};
    $self->{colorJList} = undef unless exists $self->{colorJList};
    $self->{colorJPanel} = undef unless exists $self->{colorJPanel};
    $self->{dottedArcJButton} = undef unless exists $self->{dottedArcJButton};
    $self->{dottedFillArcJButton} = undef unless exists $self->{dottedFillArcJButton};
    $self->{dottedFillRectJButton} = undef unless exists $self->{dottedFillRectJButton};
    $self->{dottedFillRountRectJButton} = undef unless exists $self->{dottedFillRountRectJButton};
    $self->{dottedLineJButton} = undef unless exists $self->{dottedLineJButton};
    $self->{dottedRectButton} = undef unless exists $self->{dottedRectButton};
    $self->{fillArcJButton} = undef unless exists $self->{fillArcJButton};
    $self->{fillRectJButton} = undef unless exists $self->{fillRectJButton};
    $self->{fillRoundRectJButton} = undef unless exists $self->{fillRoundRectJButton};
    $self->{imageJButton} = undef unless exists $self->{imageJButton};
    $self->{lineJButton} = undef unless exists $self->{lineJButton};
    $self->{rectJButton} = undef unless exists $self->{rectJButton};
    $self->{roundRectJButton} = undef unless exists $self->{roundRectJButton};
    $self->{stringJButton} = undef unless exists $self->{stringJButton};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{lineJButton} = 'javax::swing::JButton'->new();
        $self->{rectJButton} = 'javax::swing::JButton'->new();
        $self->{arcJButton} = 'javax::swing::JButton'->new();
        $self->{stringJButton} = 'javax::swing::JButton'->new();
        $self->{charJButton} = 'javax::swing::JButton'->new();
        $self->{roundRectJButton} = 'javax::swing::JButton'->new();
        $self->{imageJButton} = 'javax::swing::JButton'->new();
        $self->{fillArcJButton} = 'javax::swing::JButton'->new();
        $self->{fillRectJButton} = 'javax::swing::JButton'->new();
        $self->{fillRoundRectJButton} = 'javax::swing::JButton'->new();
        $self->{dottedLineJButton} = 'javax::swing::JButton'->new();
        $self->{dottedRectButton} = 'javax::swing::JButton'->new();
        $self->{dottedArcJButton} = 'javax::swing::JButton'->new();
        $self->{dottedFillRectJButton} = 'javax::swing::JButton'->new();
        $self->{dottedFillArcJButton} = 'javax::swing::JButton'->new();
        $self->{dottedFillRountRectJButton} = 'javax::swing::JButton'->new();
        $self->{colorJPanel} = 'javax::swing::JPanel'->new();
        $self->{colorJList} = 'javax::swing::JList'->new();
        $self->setLayout('java::awt::GridLayout'->new(17, 1));
        $self->{lineJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{lineJButton}->setText(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'))->getStaticName());
        $self->{lineJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66526 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mouseClicked {
                my ($self, $evt) = @_;
                $self->{jouter}->lineJButtonMouseClicked($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66526'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66526'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66526'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{lineJButton});
        $self->{rectJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{rectJButton}->setText("Rect");
        $self->{rectJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66744 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mouseClicked {
                my ($self, $evt) = @_;
                $self->{jouter}->rectJButtonMouseClicked($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66744'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66744'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66744'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{rectJButton});
        $self->{arcJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{arcJButton}->setText("Arc");
        $self->{arcJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66962 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->arcJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66962'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66962'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN66962'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{arcJButton});
        $self->{stringJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{stringJButton}->setText("String");
        $self->{stringJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67180 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->stringJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67180'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67180'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67180'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{stringJButton});
        $self->{charJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{charJButton}->setText("Char");
        $self->{charJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67398 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->charJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67398'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67398'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67398'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{charJButton});
        $self->{roundRectJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{roundRectJButton}->setText("Round Rect");
        $self->{roundRectJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67616 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->roundRectJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67616'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67616'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67616'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{roundRectJButton});
        $self->{imageJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{imageJButton}->setText("Image");
        $self->{imageJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67834 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->imageJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67834'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67834'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN67834'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{imageJButton});
        $self->{fillArcJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{fillArcJButton}->setText("Fill Arc");
        $self->{fillArcJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68052 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->fillArcJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68052'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68052'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68052'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{fillArcJButton});
        $self->{fillRectJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{fillRectJButton}->setText("Fill Rect");
        $self->{fillRectJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68270 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->fillRectJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68270'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68270'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68270'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{fillRectJButton});
        $self->{fillRoundRectJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{fillRoundRectJButton}->setText("Fill Rnd Rect");
        $self->{fillRoundRectJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68488 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->fillRoundRectJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68488'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68488'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68488'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{fillRoundRectJButton});
        $self->{dottedLineJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{dottedLineJButton}->setText("Dot Line");
        $self->{dottedLineJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68706 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->dottedLineJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68706'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68706'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68706'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{dottedLineJButton});
        $self->{dottedRectButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{dottedRectButton}->setText("Dot Rect");
        $self->{dottedRectButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68924 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->dottedRectButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68924'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68924'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN68924'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{dottedRectButton});
        $self->{dottedArcJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{dottedArcJButton}->setText("Dot Arc");
        $self->{dottedArcJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69142 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->dottedArcJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69142'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69142'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69142'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{dottedArcJButton});
        $self->{dottedFillRectJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{dottedFillRectJButton}->setText("Dot Fill Rect");
        $self->{dottedFillRectJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69360 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->dottedFillRectJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69360'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69360'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69360'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{dottedFillRectJButton});
        $self->{dottedFillArcJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{dottedFillArcJButton}->setText("Dot Fill Arc");
        $self->{dottedFillArcJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69578 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->dottedFillArcJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69578'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69578'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69578'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{dottedFillArcJButton});
        $self->{dottedFillRountRectJButton}->setFont('java::awt::Font'->new("Dialog", 0, 10));
        $self->{dottedFillRountRectJButton}->setText("Dot Fill Rnd Rect");
        $self->{dottedFillRountRectJButton}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69796 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->dottedFillRountRectJButtonMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69796'->can('new') ? 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69796'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel::AnonymousN69796'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{dottedFillRountRectJButton});
        $self->{colorJPanel}->setLayout('java::awt::GridLayout'->new(1, 1));
        $self->{colorJPanel}->add($self->{colorJList});
        $self->add($self->{colorJPanel});
}


sub dottedFillRountRectJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::dottedFillRountRectJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::dottedFillRountRectJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{dottedFillRountRectJButton}->getText());
}


sub dottedFillArcJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::dottedFillArcJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::dottedFillArcJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{dottedFillArcJButton}->getText());
}


sub dottedFillRectJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::dottedFillRectJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::dottedFillRectJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{dottedFillRectJButton}->getText());
}


sub dottedArcJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::dottedArcJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::dottedArcJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{dottedArcJButton}->getText());
}


sub dottedRectButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::dottedRectButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::dottedRectButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{dottedRectButton}->getText());
}


sub dottedLineJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::dottedLineJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::dottedLineJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{dottedLineJButton}->getText());
}


sub fillRoundRectJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::fillRoundRectJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fillRoundRectJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{fillRoundRectJButton}->getText());
}


sub fillRectJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::fillRectJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fillRectJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{fillRectJButton}->getText());
}


sub fillArcJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::fillArcJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fillArcJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{fillArcJButton}->getText());
}


sub imageJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::imageJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::imageJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{imageJButton}->getText());
}


sub roundRectJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::roundRectJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::roundRectJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{roundRectJButton}->getText());
}


sub charJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::charJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::charJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{charJButton}->getText());
}


sub stringJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::stringJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::stringJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{stringJButton}->getText());
}


sub arcJButtonMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::arcJButtonMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::arcJButtonMousePressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{arcJButton}->getText());
}


sub rectJButtonMouseClicked {
    my ($self, $evt) = @_;
    return $self->SUPER::rectJButtonMouseClicked(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::rectJButtonMouseClicked');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{rectJButton}->getText());
}


sub lineJButtonMouseClicked {
    my ($self, $evt) = @_;
    return $self->SUPER::lineJButtonMouseClicked(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::lineJButtonMouseClicked');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolFactory'))->getInstance()->setSelectedTool($self->{lineJButton}->getText());
}

use java::lang::Object ();
# use java::awt::Font ();
# use java::awt::GridLayout ();
# use java::awt::event::MouseAdapter ();
# use java::awt::event::MouseEvent ();
# use javax::swing::JButton ();
# use javax::swing::JList ();
# use javax::swing::JPanel ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::ToolFactory ();

1;

