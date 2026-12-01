Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161080;
	b=yajMIL1STWKKiKuGYtWLGIZbh/KdxgeOzQ3TnDtYxb72Zglk9XvMKeR8TBbsR3xEbI0Y
	 6EhJdiIh5/ZVoqObLJYnao9NtHZDtVTYukEFnH+/vD7VLlZB0T8DXNnHgyr6qZFEuU3ml
	 mPv0qYZJOZuNqb4qGSlVgSTKM2ngj5TiuygZtMjcP/R3hS+GkrR/sRqYlYn5ilAChbuZG
	 FLEv5Acyd/FcN61OyxM3tc+GovCI+hxTeu+FM28DxyWrDLRRgQqhlX18wuY8GyCAZM+xA
	 tTZmYPFJTBTbJ/5nNkqdThzp6EUfr01OD63czuwg5CqZ5heH3l+SJTZr3XYn6reaiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161080;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QlrIrpj5BNz4t/+W1jvJtSXmku7wsIHk9m7XxJjfrx4=;
	b=0HC5ClJPgOj5LzOkpzGgYudVVX/NgslJQFLAtHW6UWljyl4SEf+wa9A8dwca4cXYGVYe
	 yDsec9MWnqFRQ6NYDTQKDQhAptH+J3C3XtGO5c5VnRlF2jCYjr4jktz5U76XxWlD8XNyZ
	 ZaG+Urt/Rk7Aj795DLoU4BiKFi9ZgeenpQ8q1bccBAAuc+CaNQilyV+bLpPLv0zeAeH3a
	 R/BXfO9o+7lmWn+KmoTtfHe8Wr5otnpv3ngqtJE1J+/6Tliubyi90NSXZWNbdtmYf0sOE
	 0UxoYUCP84qkpeQ4okzSjxBC6VeCgAhxOQNZQ+u1guHHLCWfLj6wUxiy0mqx9I+Kz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=tVZuK6RT;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FC4606A322;
	Tue,  1 Dec 2026 21:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=tVZuK6RT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796161076;
	bh=KLM4MM6bs+npOiy5qUDXyMbCBfIO9Ii7VvKL8FBtdq0=;
	h=From:Date:Subject:To:Cc:From;
	b=tVZuK6RTM0vqH0xHr3QvjppOu1Ofn91SB2cisXbGbVwZZXglsd9cKyDoJH5NZgaIy
	 aeDt8oYEJjP9y+wGIie/M8Tjpf61f0XXK7tihnJ1VIMhEO6zI7J3fsZS0XVHRZgoal
	 zbEBl242/z9J0gSyMGSdcW9hjC5sYC+6aHgB/wJg=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Tue, 01 Dec 2026 22:37:33 +0100
Subject: [PATCH v2] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in
 recursive kbuild
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwQ6CMBBEf4X0bE27IKIn/8NwgHa1VVO02yKG8
 O8WNPHqafImszM7MkJvkdg+G5nH3pLtXAJYZUyZxp2RW52YgYBSCplzHynwoSq5x2CiuyZto71
 p4hUoIcUu35QaWLq/ezzZYek+1h+m2F5Qhbnwm/D4iGk0/GLGUuj8a/mol7P7z3gvueQaRAHNF
 spCtIcnWiJSJpq1w8DqaZrefO6HXO4AAAA=
X-Change-ID: 20261013-rust-x86-rethunk-rebuilds-82c0109356d2
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796161075; l=2350;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=KLM4MM6bs+npOiy5qUDXyMbCBfIO9Ii7VvKL8FBtdq0=;
 b=kJZNBpXKenF7H3IVzvAd0uuVbrijbkybsrUdpUhDxdi/y6PgO2g36QqQYVV/6ZAGqIzlSjnpI
 4b1g9O6tZK8BJJH4MH6dT6c+DqAJ6WkohACRnLUcHvHMKoR7WBizqlt
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Currently the initial modificiation of REPTOLINE_RUSTFLAGS is an append.
There is no initial (re)set of the value.

When kbuild is invoked recursively, for example through a top-level
`make pacman-pkg` invocation, then the inner instance of kbuild will
inherit the value from the outer one and append the same values again.

Switching between recursive and non-recursive invocations of kbuild in
the same build tree changes the Rust compilation command line and Rust
code is rebuilt. While this is harmless, it is slow and unnecessary.

Replace the initial append operation with a regular assignment. This
avoids the duplicated values in a recursive kbuild invocation and
therefore also the spurious rebuilds.

RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
further up in the Makefile.

Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Changes in v2:
- Rebase on rust/rust-next.
- Adapt to 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds")
- Link to v1: https://patch.msgid.link/20261013-rust-x86-rethunk-rebuilds-v1-1-d2042a72640b@weissschuh.net
---
This is the only instance of this problem in my kernel configuration.
---
 arch/x86/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index 83b07961b850..873ad2f79b93 100644
--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -21,7 +21,7 @@ RETPOLINE_CFLAGS	:= -mretpoline-external-thunk
 RETPOLINE_VDSO_CFLAGS	:= -mretpoline
 endif
 RETPOLINE_CFLAGS	+= $(CONFIG_CC_OPT_INDIRECT_BRANCH_CS_PREFIX)
-RETPOLINE_RUSTFLAGS	+= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
+RETPOLINE_RUSTFLAGS	:= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
 
 ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern

---
base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
change-id: 20261013-rust-x86-rethunk-rebuilds-82c0109356d2

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

