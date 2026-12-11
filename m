Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994334;
	b=wYJ4Ar/HIHQSCRngWl/WsetNQ5W0LBwrGkTStW61aHVUYgd6YNaVsuWFPgegquu03w3y
	 L0ke9eg3qi1+0PSrrDKcaWUPk2da2YsYxlsIQPewQ2o/dCOHhYScRYAlCr8dXihQSpFj6
	 RdH40SSjcJJY4HhD4rf9EVZOPEzjP31E6vMBxojbed4qyx5iGVlVAbKmbGKxiGOCP4HaH
	 cWcOgkwGs0SRf3lGCmcHX3Eidr1zci2201IdR/T2jVTN062JX/hWoQaC9kwuAJVPry9HR
	 v5mvfoNbTF3O5FtjPIEdwSD4cemOlcRSV8RSTpKizBadEGs+K+5blR3b9O5CZBoPkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
	b=DGUcPPlTJSZ0n4Bv7vpIhKWJWny3623CcUlor/8kMOXxH1po2+qO1eWxhLp40+5oWzj6
	 GJdcCh8VT+UiANb06U/CtR8ulbSP/eIDoPj/ZmU2fe5wnMuuA7WG6kqZPtXZ31D3qX3YF
	 Nh3PsTYDQimFGPk/CUFdB1ITdO5oJQlbP3jQkWWr4w0Ihl1jAkCP9HIak1r74TULGQicc
	 AqpJEMOPH/Kr58oUBxjftnx777QTZQDU2Ya95Dhj+dCjBxi3jyyEy+W1Y2ik/Jz+HqLvD
	 /QlkY6koBHs44WOvHy2hDtUpxgQyZAGtPQ9Yzu4cDJWfiVtFONbixbRQ7iq6dlJwyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxEDS1M4;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECBF606A339
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECBF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxEDS1M4
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso369338a91.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994333; x=1797599133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=AxEDS1M4dcaSKmMENlQauooIx9YDqF6zrPo5cUcykrS2Py3YL4fe2Mer9mMCzrHROy
         OxwdSKKV4Eskfzw9iQOItKBwTIDilGbEEOWgpQRZ+zFMnqdglDiLBLf0ZDVhhLNPdL+Q
         oUyLZlH3RdiLmy3U/Fti3djlvrLqbIbHkEo8YluW9lxxU1EURo+zsGItjuJzwgUYIrj4
         E/lwvy8peSkPRIzhepgd8mqGxg5cEpq27GKnR+TAf8n6kwqV9O7dfhmULjJiq8PSSSD3
         WnIZuYsw77vZ8HwqyJR8QE3Xc7iMjrPBuEp0t4Cx9vEY5iFZqNMvtYFN/Jb5gMZhyhpB
         UNmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994333; x=1797599133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=CegjzB8nKM63AmEhSqy0S5Vyx6zJQqZNN6TT1fZJSZIVGg5gg7phx1vOeyh0mu2jxB
         cXWgPB64sWs3sbo4haTstGZ9VYgzrq8W3T3gJEDMyac27hbbh/b9LYRiYUhluNvERJ9a
         JujEKsMw7SLZkKFytrlyEAU1/d/zJhQLftErtjiRTKtvEyrZvjg+xEqidks+mf1GxWZs
         tHnKhylrEhzzKy5Wo7BsSkqFs3qbaW5hTNNDiCHYyyBwUbrXAJjQnBss7VCKNdNqmhAz
         AShMN+N0Vy6rbgNBF/LhpYphW098NhNc5j8zuBoEnIbbHkGm0/0uWXL+Owx0A4r5/8WK
         4TpQ==
X-Forwarded-Encrypted: i=1; AL+hErGXzG5MerrMKZTc5tkPofgOFve1A0DVPNqVlMPtTnhFUKJZqWkN2OSl2CBRgLgyKMthPO6aaJql7HFCYMcc4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uELw2xJhpeQgd5tgqf4xJTSu6Zqf6A/i69JYI6AI7V5OSB+N/8m
	coqEQUVLjY66zjm8j/z0Jtaakt1OAJpHC+Pur+jUnGcwPNpNABrSF6yp
X-Gm-Gg: AZFdTZdlvfG281xpQ/YcOyK5okLEKMidDh0DIuev1H1YdGZtJs8ZwCjE+dNN9P2BZ2P
	mL8j8olnL1QdcbEBRVpUHyQTK2y4lmUVOVUiEGmmLQ9vkEh7n1gP4Un46UJYflNIh4+M+LyYPnG
	GxpZWOdsL1wfbYzsPavYI1Om2Y7xQX2NYQ2FyhpQJ9BFnJLE0/7YemOinN0+G5JsIDsJ7VN9njh
	A4GHBOGtX4lAgcBdmsdidzK38cYOpaMGJEaE5fVEDBtEgjaG9Xulfh0L+hqysAz/J0z1RPWj/9k
	3cqMa1Kx1gyXfVIVAQKlYM3cF3kcw9TDRknYYQnj2Pa9MTmGXXljnS2Al4ORjG6qQLgYuaZ6Ro1
	C/PAMNs9v9LpyNz/t7iUm9LUbfskm7GlQnAgpWjYbX32CWnMcOgaoMnr0VVRmqdhV8e5S/vvGaQ
	z10vVQNgyZFoI4+dvfvyuSnHpQhrK9xWNuNZuBtWvyBlReu3NV/cSl5EN8zdAr27gsQiq9O03xq
	927DIveSEdZcXzncwvkzBWn/LDwqraHZo69d0R+MeHwhtZl+240kAtNSClxAI3bGqdlafJz757C
	le6Bp62zj3BNEQrfAMvBcSqI5w+uq7Ixz5659NbdmuWhHlmbw0cDdtLnFMHtQiCWOfu10WJoTbE
	8YaWN2sv9Iw7vrXJxyBGfVFn/cQ==
X-Received: by 2002:a17:90b:5810:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b8c300fd14mr957533a91.39.1796994333145;
        Fri, 11 Dec 2026 05:05:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm3635980a91.16.2026.12.11.05.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:32 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 11 Dec 2026 21:05:20 +0800
Message-ID: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261211-binder-review-13-85ff6e64d293
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0013
Checked binderfs registration, its superblock initialization and the
UAPI constant against the former C implementation. Built on Linux
7.4-rc5, x86_64, with LLVM and CLIPPY=1, including rust/kernel.o and
drivers/android/binder/. The existing static magic-value check fails
on the baseline and passes with this change. A mounted filesystem's
statfs()/fstatfs() results have not been tested on a running kernel.
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-13-85ff6e64d293

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

