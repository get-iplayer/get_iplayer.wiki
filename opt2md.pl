#!/usr/bin/env perl

# ../get_iplayer/get_iplayer --nocopyright --dump-options | opt2md.pl > options.md

use HTML::Entities;

my @toc = ();
my @dmp = ();

my $format = 'A1A51A1A46A1A*';

while( <> ) {
 	chomp( my $line = $_ );
 	next unless $line;
	if ( $line =~ /:$/ ) {
 		(my $sh = $line) =~ s/:$//;
 		(my $sh_id = lc($sh)) =~ s/\W+/-/g;
		push @toc, "\n* [$sh](#$sh_id)\n";
 		push @dmp, "\n", '<a id="', $sh_id, '"></a>', "\n";
		push @dmp, "\n### ", encode_entities( $sh, '&<>"\'' ), "\n";
		push @dmp, "\n|Command line|Options file|Description|\n";
		push @dmp,   "|------------|------------|-----------|\n";
	} elsif ( $line =~ /^\s{4,}\S/ ) {
		push @dmp, "\n", $line, "\n";
	} else {
		my( undef, $cli, undef, $file, undef, $desc, undef ) = unpack( $format, $line );
		$cli =~ s/([^\.]\.{1,2})$/$1\./;
		push @dmp,  "|", encode_entities( $cli, '&<>"\'|' ), "|", encode_entities( $file, '&<>"\'|' ), "|", encode_entities( $desc, '&<>"\'|' ), "\n";
	}
}

print "## get_iplayer Options\n";
print "\n([Return to ToC](documentation))\n";
print "\n## Table of Contents\n";
print @toc;
print @dmp;

__END__
