Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738367;
	b=XtLxd9eI9FHC8kj3E2LnKDKi4VdoQwZ60PBls4sMnOrEbZpHJqmgp73dPow/olVB91wy
	 D7C/MkArJMVnCpV9juRWYev4s0ZfVRXu0p67KLZKHk51ksWQ3tbOaI76bdMtAu6JIghg6
	 NHQp2ruWWAbQUz8v9JqxEbbGPSXLOzLR2x804175Ghe5sV9fI/ksljIOclwc+cj5TEZ/O
	 qMNruvvjlVPG8/TWVdnF1EuKGQaXhUaV3+oPHucrZwZEWP0KJQTwgYbXtmp7RwD+EfC+o
	 GvtLsV+cR/cvmhWNnevMiOIaJiS+xZkVkIRVaS+79Yb8gqtY9ONUqp7h/JocWp3+W3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DyBBgP/ZQyAIjwEEUgot4nS1txthNcbkIxyp7zEjg0s=;
	b=5tKv+l1HofI1+3BAgt3+41p0MeWldUAPbswnwPnEHmP5WrgapTxclfw78WX0ERVKkEkD
	 +q8+tjnAjUFF1ZeHyc3/z+Kca7Bj9puImo5gfeeKeFEI0yCMvtZwVUui2ncqW0t1tI2jS
	 8QFOYkUdLAHb48vWNuegVppGT/RMRa0/+iYhQD7pPpNpQ5UbdrYmtw3jzfDMzUjUWznpJ
	 mrTVoMi4Da28XwtwvENbgl7tte3L6lrLK+74QYI79i6f59yb+fSOGG9eNHswNtVnSwmgD
	 mx/9pn4J6Wx83fN13DI3N/ab2ydxa/W8QMM0kw/HbTwXPCTXQOVHgtecJNHqjVj+D7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/azfmgv";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D00606A31F
	for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 17:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/azfmgv
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so55645175e9.0
        for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 09:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738365; x=1799343165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DyBBgP/ZQyAIjwEEUgot4nS1txthNcbkIxyp7zEjg0s=;
        b=M/azfmgvJtel1+5fD2jcC42IsrMLrl0QaZYSL/KNJEuh/5R83k6mVubAZaw5zHMFtX
         +C2ASItjHOS8kn7TafAuWNijQYHo/luYk3cLJwEC5Hj+Sot3T/xTk0iL3oGSK41RObbE
         Vyc8BZY5Vw2hk1RHNbel96arzicIj3xya0NlBHuy6paVk2Bl2eW9w1q2bWN52AnsIBWy
         2HkE4K0qVtWPsHW42h9kr/iTu+hCz9sdQylLEdAF945ZX7J0yNlQb/xi6HaMxgPO+bst
         sA/j49FtlEPSCBEM6wTLBMQgN2UkLAE+fFnnqMAcGE8xTFQzART7bpHMLR7XssE54mPo
         fcAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738365; x=1799343165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DyBBgP/ZQyAIjwEEUgot4nS1txthNcbkIxyp7zEjg0s=;
        b=julEX/9sEiALZTVmJ7BuSa6JWGG48qRkdu5q9hBHwYft2g/gnZrar7oasn6ABjgk98
         G6J+UOniBJgZ0LkKPTVg634qnHwmJUWK+hUIohg5kLI8wR3Hyf0vHaNWd4xqImY0wicp
         dBPH0NWEkTa3swN942bvbnFLVgxLBHyLi8SxwCLXubP6jUp4ljc2BZvNnxYePITuyxJa
         GXz1zuG7UAdl1iicFCLs2IxkKvemiVKvC9semuobt2idkG9ZOnqBdlIUqxuY358mtL9H
         oG3GJFWNz/snb4QKE0+H8aM/Fm3WVUuoo2ychpqYYwvNj7pfzdzS5M+qgi5ZT6pYKPKi
         bPag==
X-Forwarded-Encrypted: i=1; AL+hErGopgEAAPXFZrClZ5GG7jpsjPsEfRcrci5XYBfYsVMLR/6ChFw9BI7Y2uv1iWty42MAYtyf6EhfUYH+lTSXzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEh6SfvGRuTO0WewugepFfb01FYz+80F6E3z+rNC92Jo+xu7s73
	0Cuuh8Lpbn6lb03899np31spg+iaE62xXCLKT9uozObw2BbmfhieHEuH
X-Gm-Gg: AZFdTZctvHXQARMSnKXi+hCVs5rM+s7IsBn2ZGGFaUbo4eNumo+dorbOlRLl/EIhkLh
	tQ0LSqO4f9qxx47zmei2gWTgY9B7B9qNLwQS9ODizJmpxdnsgFMdFJQRXhfQqiWraGIWNtVr+Jj
	hCT+FgtZmLECDdHHsIfiqF9S6mEkib6MEgfonorRSOwZJ+PQBkLFVFSGFM+q00je8Uk9w/AqzJF
	yuoLcDpLeGhIdWGjOsEOxUvq4VSa++Nfz7B805X0yUvYjFcyh5PYWYC4KMMxDCNu6yDtAoS4BEN
	rw7PWc0FTe/OpJ3UCBviiD0Nqn7ohvCrtTkSpW1TNcxglF75p28eHr0/+sNSJw7HpS8OYgA4muz
	1OtaJp6EreEJ/V4/q5N7+Wa5/OUoGrSZKRakqhgfMM7imrxHaC4QA1jXjexyJtTiF1XdrM0EG5U
	UC73pFcPfgg8BtlNfXnLKUr0/7pcnSsmPaSTSUSUUpmQm5fwEZkDuXU6Q/sAB3/iJFJyisL3JZX
	gn9H+cLzVrinAX66hMrunJxQnttegudtVAMw8J029sCz80GP3QVdjyGUjcW4qmx0ugwWvdqp8rv
	DAzsKrnhV5fIXNr0M5tJkIV4ppQCVIjXL43oXS7X8WLRP2I3kjYaGpsFQ9TA14V/TSqJPdg0VH+
	JLli24ih8kZ7lpc6Pd7O8bOos3Ub270ozIcOj8u8=
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id 5b1f17b1804b1-4bdcf8914f9mr361152505e9.10.1798738365383;
        Thu, 31 Dec 2026 09:32:45 -0800 (PST)
Received: from piko ([156.203.155.175])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm940116485e9.14.2026.12.31.09.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:32:44 -0800 (PST)
From: Mostafa Mahmoud <mostafasensei106@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	Mostafa Mahmoud <mostafasensei106@gmail.com>
Subject: [PATCH v2] rust: print: document SAFETY comments in rust_fmt_argument and call_printk
Date: Thu, 31 Dec 2026 19:32:36 +0200
Message-ID: <20261231173236.25891-1-mostafasensei106@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125735.237371-1-mostafasensei106@gmail.com>
References: <20261231125735.237371-1-mostafasensei106@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replace the placeholder // SAFETY: TODO. comments in rust_fmt_argument
and call_printk with explicit safety justifications, document the caller
contract in rust_fmt_argument's Safety doc section (removing the
clippy::missing_safety_doc expectation), and exclude format_strings::CONT
from call_printk's safety contract and comment.

Signed-off-by: Mostafa Mahmoud <mostafasensei106@gmail.com>
---
Changes in v2:
- Move rust_fmt_argument()'s caller contract into a `# Safety` doc section
  and remove `#[expect(clippy::missing_safety_doc)]`.
- Exclude `format_strings::CONT` from call_printk()'s `# Safety` doc
  section and safety comment.
- Link to v1: https://lore.kernel.org/rust-for-linux/20261231125735.237371-1-mostafasensei106@gmail.com/

 rust/kernel/print.rs | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/rust/kernel/print.rs b/rust/kernel/print.rs
index 0d62beeed..e2b12a226 100644
--- a/rust/kernel/print.rs
+++ b/rust/kernel/print.rs
@@ -18,8 +18,13 @@
     },
 };

-// Called from `vsprintf` with format specifier `%pA`.
-#[expect(clippy::missing_safety_doc)]
+/// Called from `vsprintf` with format specifier `%pA`.
+///
+/// # Safety
+///
+/// - If `buf < end`, `buf` must be valid for writes up to `end`.
+/// - `ptr` must be non-null, properly aligned, and point to a valid
+///   `fmt::Arguments<'_>` that remains valid for the duration of this call.
 #[export]
 unsafe extern "C" fn rust_fmt_argument(
     buf: *mut c_char,
@@ -29,7 +34,8 @@
     use fmt::Write;
     // SAFETY: The C contract guarantees that `buf` is valid if it's less than `end`.
     let mut w = unsafe { RawFormatter::from_ptrs(buf.cast(), end.cast()) };
-    // SAFETY: TODO.
+    // SAFETY: By the function's safety contract, `ptr` points to a valid,
+    // aligned `fmt::Arguments<'_>` for the duration of this call.
     let _ = w.write_fmt(unsafe { *ptr.cast::<fmt::Arguments<'_>>() });
     w.pos().cast()
 }
@@ -96,8 +102,8 @@ pub mod format_strings {
 ///
 /// # Safety
 ///
-/// The format string must be one of the ones in [`format_strings`], and
-/// the module name must be null-terminated.
+/// The format string must be one of the ones in [`format_strings`] other than
+/// [`format_strings::CONT`], and the module name must be null-terminated.
 ///
 /// [`_printk`]: srctree/include/linux/printk.h
 #[doc(hidden)]
@@ -109,7 +115,12 @@ pub unsafe fn call_printk(
 ) {
     // `_printk` does not seem to fail in any path.
     #[cfg(CONFIG_PRINTK)]
-    // SAFETY: TODO.
+    // SAFETY: By the function's safety contract, `format_string` is one of the
+    // valid, null-terminated strings in `format_strings` other than `CONT`
+    // (expecting a null-terminated module name and a `%pA` argument), and
+    // `module_name` is null-terminated. `args` is a valid, aligned
+    // `fmt::Arguments<'_>` that remains alive for the synchronous duration of
+    // `_printk`.
     unsafe {
         bindings::_printk(
             format_string.as_ptr(),
--
2.98.0
