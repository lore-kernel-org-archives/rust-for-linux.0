Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.3.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440950;
	b=Ruu3IPGblu2iARXqNqgSCXFxzlB3GfqJS4haI18QZSGqzzZB7+VwFmUj8d9u6JcNXM4K
	 IGHVR/2Nx9skopg5TN+zIXblUSIukP1QJeut8qQPdAxTdSae/p0k5be83nbQgqoyX6qk3
	 wTcyY0DY8hhTZTDe5EACgGGi8QB2KqlY5dd9D3xBOXHEsA2Z7R8yXA7yBd1WzKC4Rp2L7
	 O85JSvRrip+rNR7A9GUIdULzzejnOCWfR4mwBBHkWL4Jdw7s9MTpfo1yFX+JWB1jikZY6
	 tcMHlQZ6tvL7lR+4D6gKJwRwTapD3jF3XhpAKc+xmQzYN8QTfsHCSIrvSbXqS8URtJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440950;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=RT3bju+FxC1sMnoDzo7c0aNd/5k+/d9e18h99FicTf0=;
	b=2+pcSIF3L2GPkgLnRf7mF3FQ8gnKOdFgqetlb/zc5KBDafdZH3MP5mapSV6ZouTaR6nY
	 t0TpVwqqRctJgVvwYQxevELyMbDMPqahsKkxIMhz6RLgH0PizpkuzJdAEb3Z1Ldhxy5QU
	 1x4NT6YOosWjeaOjZErZcpvO3UBXdqUcXQNyXthDQYCNiIRQeXAo6GYZ6dhMvS/q+1I6K
	 Dm1Q22Qf4vRAsavZ71ziobXpsbRStSgAaCT2os1BECjlyjVICeeKtk5MNrsBwA3D2t2Jk
	 2qtQTwaAiig5TZ0tpJOdWeFIDMNb6tl4TsFOGxT70WgIdXHRzTZCLu/CEaUM5ae8nrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=faris0x.dev;
	spf=pass smtp.mailfrom=rsend.faris0x.dev;
	dkim=pass header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=GLN6sALk;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=K4vjSUZH;
	arc=none smtp.remote-ip=54.240.3.16
Received: from a3-16.smtp-out.eu-west-1.amazonses.com (a3-16.smtp-out.eu-west-1.amazonses.com [54.240.3.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D56606A31F;
	Mon, 28 Dec 2026 06:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=faris0x.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.faris0x.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=GLN6sALk;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=K4vjSUZH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=faris0x.dev; t=1798440948;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=RY3kopm6uPcUYpqnIQ3fHJddjN/0+VD6Gzz5kVHTwl4=;
	b=GLN6sALkDqGtDjJrIdKFlbOOmdEvPnjakqFVPExiOQdoB3VKuUoTJ44wuFv2m0nF
	gx7a5K054o042vYIeuZAc6S/QYCVDDDI1TdwBp3gSySJRZyzh12HiqDDajnkFHXCtcY
	pCyu3RzoRN144gj8dXKDDHWz8Pv/YwkPTW9vrTmY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1798440948;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=RY3kopm6uPcUYpqnIQ3fHJddjN/0+VD6Gzz5kVHTwl4=;
	b=K4vjSUZHmRMaLrsaWyQAfS1/PPjQf3EuhDtKzJWbK1a95/M9Fi/1K8mktsAqI/r9
	GRL+227RPTc5Ak1yutTEa63ZW2Dc5GojTdOkdVnz75F5ZjxITi4wPUxx30PGWJ3DT5m
	xjfB5F+l79uOjkrC226tRtJtZM0Tz51qdthYrSQY=
X-Mailer: git-send-email 2.98.0
From: Faris Alfarhan <alfarhan@faris0x.dev>
To: apw@canonical.com, joe@perches.com, dwaipayanray1@gmail.com, 
	lukas.bulwahn@gmail.com
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] checkpatch: add warning for panicking Rust methods
Message-ID: <010201a2bb6f125c-15fd5fa3-3c03-4d54-b23e-1ce52b40df84-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 06:55:48 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.DqRHLKijaGMkx+IFVMmt3hrkogvWkP5VTk8ZpHVn0s7vYsmCoNZC0Nnr6UTa5Gx8ibOeK5FaMJCOUZYPFJAJ/ULvApBQ24PbYT191wo90/nz7zwMaAjyu1+l2U50tf8zSKH+cQj37gnFZuf5mMcaehNiTgdHhbVIBDyOlCnwB/U=:1.eu-west-1.xc5b6Z4+0WlftYwtQHAHsTtsfYdZQImSOXWypZD9BdY=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.3.16

Rust panics currently crash the kernel, so warn about common panicking
methods such as unwrap() and expect() in patches touching Rust files.

Also teach sanitise_line() about Rust raw strings, including multiline
ones, so calls inside string literals are not reported.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.=
com/Rust-for-Linux/linux/issues/1191
Signed-off-by: Faris Alfarhan =
<alfarhan@faris0x.dev>
---
 Documentation/dev-tools/checkpatch.rst |  7 ++
 scripts/checkpatch.pl                  | 95 +++++++++++++++++++++++++-
 2 files changed, 101 insertions(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/checkpatch.rst =
b/Documentation/dev-tools/checkpatch.rst
index 6139a08..270e1c6 100644
--- a/Documentation/dev-tools/checkpatch.rst
+++ b/Documentation/dev-tools/=
checkpatch.rst
@@ -303,6 +303,13 @@ API usage
=20
     See: https://www.=
kernel.org/doc/html/latest/process/deprecated.html#bug-and-bug-on
=20
+  **AVOID_UNWRAP**
+    unwrap(), expect(), unwrap_err(), and expect_err()=
 should be avoided in
+    kernel Rust code unless absolutely unavoidable. =
 A Rust panic crashes the
+    kernel, so prefer proper error handling.  =
Calls inside comments or string
+    literals, including raw strings, and =
in userspace or host-side Rust code
+    are ignored.
+
   **CONSIDER_KSTRTO**
     The simple_strtol(), simple_strtoll(), =
simple_strtoul(), and
     simple_strtoull() functions explicitly ignore =
overflows, which
diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 67b0e3c..2c0b20d 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -1604,15 +1604,21 @@ sub line_stats {
 }
=20
 my $sanitise_quote =3D '';
+my $sanitise_comment_depth =3D 0;
+my $sanitise_raw_close;
+my $sanitise_rust =3D 0;
=20
 sub sanitise_line_reset {
 	my ($in_comment) =3D @_;
=20
 	if ($in_comment) {
 		$sanitise_quote =3D '*/';
+		=
$sanitise_comment_depth =3D 1;
 	} else {
 		$sanitise_quote =3D '';
+		$sanitise_comment_depth =3D 0;
 	}
+	$sanitise_raw_close =3D undef;
 }
 sub sanitise_line {
 	my ($line) =3D @_;
@@ -1630,17 +1636,44 @@ sub =
sanitise_line {
 	for ($off =3D 1; $off < length($line); $off++) {
 		$c =3D substr($line, $off, 1);
=20
+		# Inside a Rust raw string.
+		if (defined $sanitise_raw_close) {
+			my $clen =3D =
length($sanitise_raw_close);
+
+			if (substr($line, $off, $clen) eq =
$sanitise_raw_close) {
+				substr($res, $off, $clen,
+				       ('X' x ($clen - 1)) . '"');
+				$off +=3D $clen - 1;
+				$sanitise_raw_close =3D undef;
+			} else {
+				substr($res, $off, 1,=
 $c eq "\t" ? $c : 'X');
+			}
+			next;
+		}
+
 		# Comments we are =
whacking completely including the begin
 		# and end, all to $;.
 		if ($sanitise_quote eq '' && substr($line, $off, 2) eq '/*') {
 			$sanitise_quote =3D '*/';
+			$sanitise_comment_depth =3D 1;
=20
 			substr($res, $off, 2, "$;$;");
 			$off++;
 			next;
 		}
+		if ($sanitise_quote eq '*/' && $sanitise_rust &&
+		    substr($line, $off, 2) eq '/*') {
+			$sanitise_comment_depth++;
+			substr($res, $off, 2, "$;$;");
+			$off++;
+			next;
+		}
 		if ($sanitise_quote eq '*/' && substr($line, $off, 2) eq '*/') {
-			$sanitise_quote =3D '';
+			$sanitise_comment_depth--;
+			if ($sanitise_comment_depth <=3D 0) {
+				$sanitise_comment_depth =3D =
0;
+				$sanitise_quote =3D '';
+			}
 			substr($res, $off, 2, "$;$;");
 			$off++;
 			next;
@@ -1653,6 +1686,41 @@ sub sanitise_line {
 			next;
 		}
=20
+		# Rust raw strings can contain quotes and span multiple lines.
+		if ($sanitise_rust && $sanitise_quote eq '' && $c eq '"') {
+			my $pos =3D $off - 1;
+			my $hashes =3D '';
+
+			while ($pos >=3D 0 =
&& substr($line, $pos, 1) eq '#') {
+				$hashes .=3D '#';
+				$pos--;
+			}
+			if ($pos >=3D 0 && substr($line, $pos, 1) eq 'r') {
+				$pos--;
+				if ($pos >=3D 0 &&
+				    (substr($line, $pos, 1) eq 'b' ||
+				     substr($line, $pos, 1) eq 'c')) {
+					$pos--;
+				}
+				if ($pos < 0 ||
+				    substr($line, $pos, 1) !~ /\w/) {
+					$sanitise_raw_close =3D '"' . $hashes;
+					substr($res, $off, 1, =
$c);
+					next;
+				}
+			}
+		}
+
+		# Rust lifetimes are not char =
literals.
+		if ($sanitise_rust && $sanitise_quote eq '' && $c eq "'") {
+			my $char =3D substr($line, $off, 16);
+
+			if ($char !~ /\A'(?=
:\\u\{[0-9a-fA-F]+\}|\\x[0-9a-fA-F]{2}|\\.|[^'\\])'/) {
+				substr($res, $off, 1, $c);
+				next;
+			}
+		}
+
 		# A \ in a string means ignore the next character.
 		if (($sanitise_quote eq "'" || $sanitise_quote eq '"') &&
 		    $c eq "\\") {
@@ -2768,6 +2836,7 @@ sub process {
 			if ($1 =3D~ m@Documentation/admin-guide/kernel-parameters.txt$@) {
 				$setup_docs =3D 1;
 			}
+			$sanitise_rust =3D ($1 =3D~ /\.rs$/);
 			#next;
 		}
 		if ($rawline =3D~ /^\@\@ -\d+(?:,\d+)? \+(\d+)(,(\d+))? =
\@\@/) {
@@ -3986,6 +4055,30 @@ sub process {
 			     "Avoid using '.L' =
prefixed local symbol names for denoting a range of code via =
'SYM_*_START/END' annotations; see Documentation/core-api/asm-annotations.=
rst\n" . $herecurr);
 		}
=20
+# check for panicking Rust methods
+		if ($realfile =3D~ /\.rs$/ &&
+		    !is_userspace($realfile) &&
+		    $realfile !~ m@^rust/(?:
+		                        macros |
+		                        pin-init/(?:internal|examples) |
+		                        proc-macro2 |
+		                        quote |
+		                        syn |
+		                        zerocopy-derive
+		                    )/@x &&
+		    $sline =3D~ /^\+\s*.*
+		                (?:
+		                    (?<!\.)\.\s*((?=
:unwrap|expect)(?:_err)?)\s*\(
+		                |
+		                    ::\s*((?:unwrap|expect)(?:_err)?)\b
+		                )/x) {
+			my $method =3D defined $1 ? $1 : $2;
+
+			WARN("AVOID_UNWRAP",
+			     "Avoid using '$method()' unless it is =
absolutely unavoidable; " .
+			     "a Rust panic crashes the kernel\n" . =
$herecurr);
+		}
+
 # check we are in a valid source file C or perl if not =
then ignore this hunk
 		next if ($realfile !~ /\.(h|c|pl|dtsi|dts)$/);
=20
--=20
2.98.0

