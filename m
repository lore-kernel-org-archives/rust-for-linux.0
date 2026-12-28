Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.6.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497074;
	b=Jhh+elQ+Zpo7gnVuaPeg00TrSLG3GABooTMRP6Q5nV4uofyinZ74u7dTcWggApLxHdVV
	 6abiTzTTiMsVVtzPR6UxxAAsR/8b4/g3MK3vkdhRh0cUjrWoLKOmRxeaGM4dAqOKrxEwF
	 1vkElMCYZUAFWU93Dh/pXpl6GmJtPTcQ/jk80xkAkUjg8chdsW9EL4N82Ru1wNn3ACoVZ
	 cAHIsc3N6ZFN9e3jp8qgsVTPe8k24OBHKIsMp2lD8vqTHpMD9q1ynuwxjHPTHLvSL5cEE
	 XPyp16+KC1SUbFNq9GOgnL89UPgbzJOxsE5fc85FTvGokKH2rbJuKvPJrmTpShokovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497074;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=nZYoINovBbWRtEr7gpo4RpFMMI+StJvavfVtsJqupcI=;
	b=10kVUmdvzTyLwBoOY1A4/pAh8D64Swq2E89/n8V8P+GrqlT6gLzyUZ/CRFVhd0PEjmo0
	 Yn28IoBta500uAb0Jb2Sk8odbBwVo6TuU4TIhugYAFA25KcLXiXEE+xcFDQPg0MpYGlJ9
	 SPRtWY93KrAdqOD13PJimokKCapGHrdnpwtGnrHMCt8CA+CVekGPxclA3ghNNHqExCfYo
	 u90LfyBFk7p0dwttxIXLGqFQTWofq47DgQHvAyX6n8wMBPNjbylwky51KR/Z9CLoHmjQj
	 t91/URThCz9HPrq7mXfLp7qxLIqbz8K3HG+RP8Ga8VTjzqrrrmGba5B0FnM8ZoK/Wtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=faris0x.dev;
	spf=pass smtp.mailfrom=rsend.faris0x.dev;
	dkim=pass header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=HpiRbg3H;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=RqhEfwBx;
	arc=none smtp.remote-ip=54.240.6.245
Received: from a6-245.smtp-out.eu-west-1.amazonses.com (a6-245.smtp-out.eu-west-1.amazonses.com [54.240.6.245])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2081D606A31F;
	Mon, 28 Dec 2026 22:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2081D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=faris0x.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.faris0x.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=HpiRbg3H;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=RqhEfwBx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=faris0x.dev; t=1798497072;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=VQr91/sdHt9g5eMgl1sWG8Qz9jSMoVSGk4JUDyrdois=;
	b=HpiRbg3HqobbIkf6rZw+dfu/WnG/bfobIJ7TXxB43YOm4yiObj4Rh8KHxKkLyQnl
	7cukIlDiNVd9i7yPKgM6fXEzK8saEY/rzmIJH419ITRkwQ9DvIuyrqb9NHa6EXVVLdF
	AXJnlOlwLA+dPZ4O+qYRjkAE8hGxZcpC6g6BcZuw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1798497072;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=VQr91/sdHt9g5eMgl1sWG8Qz9jSMoVSGk4JUDyrdois=;
	b=RqhEfwBxBtWlu0R/DnSh06d+lkW+IdwR1e6yxjbkpVdOwJMv/xpIybeEDzuXvwcx
	Mr6Ca3M0hfICdIdptbEW+4Nh7JiLjOvTUwR6NqjAilg3EFsPq5N5SRmojbBhmbSf6ox
	4HfEaK070ZSRtRGXayhRR7bFaRotZtBL81qZX9B4=
X-Mailer: git-send-email 2.98.0
From: Faris Alfarhan <alfarhan@faris0x.dev>
To: apw@canonical.com, joe@perches.com, dwaipayanray1@gmail.com, 
	lukas.bulwahn@gmail.com
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] checkpatch: add warning for panicking Rust methods
Message-ID: <010201a2bec774cc-c9ae3fea-56f4-4319-9c76-6e7bcbda1295-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 22:31:12 +0000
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
X-SES-Outgoing: 2026.12.28-54.240.6.245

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
Changes in v3:
- Fix Rust raw-string sanitising =
across multiple lines and hunks: mask the
  whole raw body in one pass and =
keep raw-string state until a real file
  header rather than resetting it =
at each hunk.
- Stop hunk lines from being mistaken for ---/+++ file =
headers during
  preprocessing, which could reset Rust mode and raw-string =
state.
- Use sanitise_line() for Rust comment-edge lookahead and restore =
the saved
  parser state afterwards, so comment delimiters inside raw =
strings or
  comments do not affect hunk state.
- Only treat Option:: and =
Result:: calls as qualified unwrap()/expect()
  calls, allowing whitespace =
around :: and ignoring other types' methods.
- Exclude =
rust/zerocopy/benches from the check.
- Accept UTF-8 characters and =
underscore-separated Unicode escapes when
  distinguishing Rust character =
literals from lifetimes.

Changes in v2:
- Rework Rust raw-string handling =
to cover multiline strings, multiple #
  delimiters, and b/c/r prefixes.
- Track nested Rust block comments and distinguish lifetimes from character
  literals, so tokens inside comments or strings do not trigger warnings.
- Ignore userspace Rust and host-side crates under rust/ (macros, pin-init,
  proc-macro2, quote, syn, zerocopy-derive), matching the updated
  documentation.
- Match qualified ::unwrap(), ::expect(), ::unwrap_err(), =
and
  ::expect_err() paths in addition to dot method calls.
- Clarify the warning wording and AVOID_UNWRAP documentation.

 Documentation/dev-tools/checkpatch.rst |   7 +
 scripts/checkpatch.pl     =
             | 202 +++++++++++++++++++++++--
 2 files changed, 193 =
insertions(+), 16 deletions(-)

diff --git a/Documentation/dev-tools/checkp=
atch.rst b/Documentation/dev-tools/checkpatch.rst
index 6139a08..270e1c6 =
100644
--- a/Documentation/dev-tools/checkpatch.rst
+++ b/Documentation/dev-tools/checkpatch.rst
@@ -303,6 +303,13 @@ API usage
=20
     See: https://www.kernel.org/doc/html/latest/process/deprecated.=
html#bug-and-bug-on
=20
+  **AVOID_UNWRAP**
+    unwrap(), expect(), =
unwrap_err(), and expect_err() should be avoided in
+    kernel Rust code unless absolutely unavoidable.  A Rust panic crashes =
the
+    kernel, so prefer proper error handling.  Calls inside comments or=
 string
+    literals, including raw strings, and in userspace or host-side=
 Rust code
+    are ignored.
+
   **CONSIDER_KSTRTO**
     The simple_strtol(), simple_strtoll(), simple_strtoul(), and
     simple_strtoull() functions explicitly ignore overflows, which
diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 67b0e3c..e5c57b7 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -1604,14 +1604,19 @@ sub line_stats {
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
 }
 sub sanitise_line {
@@ -1630,17 +1635,53 @@ sub sanitise_line {
 	for ($off =3D 1; $off < =
length($line); $off++) {
 		$c =3D substr($line, $off, 1);
=20
+		# Inside a Rust raw string.
+		if (defined $sanitise_raw_close) {
+			my $clen =3D length($sanitise_raw_close);
+			my $close =3D index($line=
, $sanitise_raw_close, $off);
+
+			if ($close < 0) {
+				my $rest =3D substr($line, $off);
+
+				$rest =3D~ s/[^\t]/X/g;
+				substr($res, $off, length($line) - $off, $rest);
+				last;
+			}
+			if ($close > $off) {
+				my $content =3D substr($line, $off, $close - =
$off);
+
+				$content =3D~ s/[^\t]/X/g;
+				substr($res, $off, $close - =
$off, $content);
+			}
+			substr($res, $close, $clen, ('X' x ($clen - 1)) =
. '"');
+			$off =3D $close + $clen - 1;
+			$sanitise_raw_close =3D undef;
+			next;
+		}
+
 		# Comments we are whacking completely including the =
begin
 		# and end, all to $;.
 		if ($sanitise_quote eq '' && substr($line=
, $off, 2) eq '/*') {
 			$sanitise_quote =3D '*/';
+			$sanitise_comment_depth =3D 1;
=20
 			substr($res, $off, 2, "$;$;");
 			$off++;
 			next;
 		}
+		if ($sanitise_quote eq '*/' && $sanitise_rust=
 &&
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
@@ -1653,6 +1694,53 @@ sub sanitise_line {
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
+			my $char =3D substr($line, $off, 64);
+
+			if ($char !~ /\A'(?:
+			        \\u\{[0-9a-fA-F_]+\}
+			      | \\x[0-9a-fA-F]{2}
+			      | \\.
+			      | [^\x80-\xFF'\\]
+			      | =
[\xC2-\xDF][\x80-\xBF]
+			      | \xE0[\xA0-\xBF][\x80-\xBF]
+			      | [\xE1-\xEC\xEE\xEF][\x80-\xBF]{2}
+			      | =
\xED[\x80-\x9F][\x80-\xBF]
+			      | \xF0[\x90-\xBF][\x80-\xBF]{2}
+			      | [\xF1-\xF3][\x80-\xBF]{3}
+			      | \xF4[\x80-\x8F][\x80-\xBF=
]{2}
+			    )'/x) {
+				substr($res, $off, 1, $c);
+				next;
+			}
+		}
+
 		# A \ in a string means ignore the next character.
 		if (($sanitise_quote eq "'" || $sanitise_quote eq '"') &&
 		    $c eq "\\") {
@@ -2755,7 +2843,13 @@ sub process {
=20
 	my $checklicenseline =3D 1;
=20
+	$sanitise_rust =3D 0;
+	$sanitise_raw_close =3D undef;
 	sanitise_line_reset();
+	my $plus_header =3D 0;
+	my $pre_hunk =3D 0;
+	my $pre_old_left =3D 0;
+	my $pre_new_left =3D 0;
 	my $line;
 	foreach my $rawline (@rawlines) {
 		$linenr++;
@@ -2763,17 +2857,43 @@ sub process {
=20
 		push(@fixed, $rawline) if ($fix);
=20
-		if ($rawline=3D~/^\+\+\+\s+(\S+=
)/) {
+		# Diff lines inside a hunk can look like file headers.
+		my $in_hunk =3D 0;
+		if ($pre_hunk && $rawline !~ /^\\/) {
+			$in_hunk =3D 1;
+			if ($rawline =3D~ /^-/) {
+				$pre_old_left--;
+			} elsif ($rawline =3D~ /^\+/) {
+				$pre_new_left--;
+			} else {
+				$pre_old_left--;
+				$pre_new_left--;
+			}
+			$pre_hunk =3D 0 if =
($pre_old_left <=3D 0 && $pre_new_left <=3D 0);
+		}
+
+		if (!$in_hunk && $rawline =3D~ /^---\s+\S+/) {
+			$plus_header =3D 1;
+		} elsif (!$in_hunk && $plus_header && $rawline =3D~ /^\+\+\+\s+(\S+)/) {
 			$setup_docs =3D 0;
 			if ($1 =3D~ m@Documentation/admin-guide/kernel-p=
arameters.txt$@) {
 				$setup_docs =3D 1;
 			}
+			$sanitise_rust =3D ($1=
 =3D~ /\.rs$/);
+			$sanitise_raw_close =3D undef;
+			$plus_header =3D 0;
 			#next;
+		} else {
+			$plus_header =3D 0;
 		}
-		if ($rawline =3D~ /^\@\@ -\d+(?:,\d+)? \+(\d+)(,(\d+))? \@\@/) {
-			$realline=3D$1-1;
-			if (defined $2) {
-				$realcnt=3D$3+1;
+		if (!$in_hunk &&
+		    $rawline =3D~ /^\@\@ -(\d+)(?:,(\d+))? \+(\d+)(?=
:,(\d+))? \@\@/) {
+			$pre_hunk =3D 1;
+			$pre_old_left =3D defined $2 ? =
$2 : 1;
+			$pre_new_left =3D defined $4 ? $4 : 1;
+			$realline=3D$3-1;
+			if (defined $4) {
+				$realcnt=3D$4+1;
 			} else {
 				$realcnt=3D1+1;
 			}
@@ -2785,16 +2905,41 @@ sub process {
 			# at context start.
 			my $edge;
 			my $cnt =3D $realcnt;
-			for (my $ln =3D $linenr + 1; $cnt > 0; $ln++) {
-				next if (defined $rawlines[$ln - 1] &&
-					 $rawlines[$ln - 1] =3D~ =
/^-/);
-				$cnt--;
-				#print "RAW<$rawlines[$ln - 1]>\n";
-				last if (!defined $rawlines[$ln - 1]);
-				if ($rawlines[$ln - 1] =
=3D~ m@(/\*|\*/)@ &&
-				    $rawlines[$ln - 1] !~ m@"[^"]*(?=
:/\*|\*/)[^"]*"@) {
-					($edge) =3D $1;
-					last;
+			if ($sanitise_rust) {
+				my ($saved_quote, $saved_depth, $saved_raw) =
=3D
+					($sanitise_quote, $sanitise_comment_depth, $sanitise_raw_close);
+
+				$sanitise_quote =3D '';
+				$sanitise_comment_depth =3D 0;
+				for (my $ln =3D $linenr + 1; $cnt > 0; $ln++) {
+					next if (defined $rawlines[$ln - 1] &&
+						 $rawlines[$ln - 1] =
=3D~ /^-/);
+					$cnt--;
+					last if (!defined $rawlines[$ln - 1]);
+					my $scanline =3D sanitise_line($rawlines[$ln - 1]);
+					$scanline =3D~ s@//.*@@;
+					my $start =3D index($scanline, $; . =
$;);
+					my $end =3D index($scanline, '*/');
+					if ($start >=3D 0 || =
$end >=3D 0) {
+						$edge =3D ($start >=3D 0 &&
+							 ($end < 0 || =
$start < $end)) ? '/*' : '*/';
+						last;
+					}
+				}
+				($sanitise_quote, $sanitise_comment_depth, $sanitise_raw_close) =3D
+					($saved_quote, $saved_depth, $saved_raw);
+			} else {
+				for (my $ln =3D $linenr + 1; $cnt > 0; $ln++) {
+					next if (defined $rawlines[$ln - 1] &&
+						 $rawlines[$ln - 1] =
=3D~ /^-/);
+					$cnt--;
+					#print "RAW<$rawlines[$ln - 1]>\n";
+					last if (!defined $rawlines[$ln - 1]);
+					if ($rawlines[$ln - 1] =
=3D~ m@(/\*|\*/)@ &&
+					    $rawlines[$ln - 1] !~ m@"[^"]*(?=
:/\*|\*/)[^"]*"@) {
+						($edge) =3D $1;
+						last;
+					}
 				}
 			}
 			if (defined $edge && $edge eq '*/') {
@@ -3986,6 +4131,31 @@ sub =
process {
 			     "Avoid using '.L' prefixed local symbol names for =
denoting a range of code via 'SYM_*_START/END' annotations; see =
Documentation/core-api/asm-annotations.rst\n" . $herecurr);
 		}
=20
+# check for panicking Rust methods
+		if ($realfile =3D~ /\.rs$/ &&
+		    !is_userspace($realfile) &&
+		    $realfile !~ m@^rust/(?:
+		                        macros |
+		                        pin-init/(?=
:internal|examples) |
+		                        proc-macro2 |
+		                        quote |
+		                        syn |
+		                        zerocopy-derive |
+		                        =
zerocopy/benches
+		                    )/@x &&
+		    $sline =3D~ /^\+
+		                (?:
+		                    .*?(?<!\.)\.\s*((?=
:unwrap|expect)(?:_err)?)\s*\(
+		                |
+		                    .*?\b(?:Option|Result)\s*::\s*((?:unwrap|expect)(?=
:_err)?)\b
+		                )/x) {
+			my $method =3D defined $1 ? $1 : =
$2;
+
+			WARN("AVOID_UNWRAP",
+			     "Avoid using '$method()' unless it =
is absolutely unavoidable; " .
+			     "a Rust panic crashes the kernel\n"=
 . $herecurr);
+		}
+
 # check we are in a valid source file C or perl if =
not then ignore this hunk
 		next if ($realfile !~ /\.(h|c|pl|dtsi|dts)$/);
=20
--=20
2.98.0

