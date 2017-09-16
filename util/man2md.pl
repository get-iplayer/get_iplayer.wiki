#!/usr/bin/env perl

# cat ./get_iplayer.1 | ../get_iplayer.wiki/util/man2md.pl > ../get_iplayer.wiki/manpage.md

use HTML::Entities;

my @toc = ();
my @man = ();

while( <> ) {
 	chomp( my $line = $_ );
 	if ( $line =~ /^\.SH\s+(.*)/i ) {
 		(my $sh = $1) =~ s/(^\"|\:?\"\s*$)//g;
 		(my $sh_id = lc($sh)) =~ s/\W+/-/g;
		push @toc, "\n* [$sh](#$sh_id)\n";
 		push @man, "\n", '<a id="', $sh_id, '"></a>', "\n";
 		push @man, "\n### ", encode_entities( $sh, '&<>"\'' ), "\n\n";
 	}
 	elsif ( $line =~ /^\.SS\s+(.*)/i ) {
 		(my $ss = $1) =~ s/(^\"|\:?\"\s*$|)//g;
 		(my $ss_id = lc($ss)) =~ s/\W+/-/g;
		push @toc, "\n    * [$ss](#$ss_id)\n";
 		push @man, "\n", '<a id="', $ss_id, '"></a>', "\n";
 		push @man, "\n#### ", encode_entities( $ss, '&<>"\'' ), "\n\n";
 	}
 	elsif ( $line =~ /^(\.PP|\.br)/i ) {
		push @man, "\n"
 	}
 	elsif ( $line =~ /^\.TP/i ) {
 		chomp( my $dt = <> );
 		chomp( my $dd = <> );
 		$dt =~ s/(\\fB|\\fR)//g;
 		$dt =~ s/\\-/\-/g;
 		$dd =~ s/\\-/\-/g;
 		push @man, "\n**", encode_entities( $dt, '&<>"\'' ), "**\n: ", encode_entities( $dd, '&<>"\'' ), "\n";
 	}
 	elsif ( $line =~ /^[^\.]/ ) {
 		(my $tx = $line) =~ s/(\\fB|\\fR)//g;
 		$tx =~ s/\\-/\-/g;
 		push @man, encode_entities( $tx, '&<>"\'' ), "\n";
 	}
}

print "## get_iplayer Unix Manual Page\n";
print "\n([Return to ToC](documentation))\n";
print "\n## Table of Contents\n";
print @toc;
print @man;

__END__
