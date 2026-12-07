Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651275;
	b=KASy/uq0OlvnzkFNawbCi6vZWUSKBGBGk0VNotziu5vNnzPOmxlqbvnIuS/qbz0wdsOU
	 N2ryrLYOpQKFXQBkgdAREpVM7umvv31eJHK2E7F4MDC4pLaTMs49g2r+JwBJXArWlh04F
	 efe70CjkleSN6xs9FST3J/yqlcuN+0twcpcxMPdZm1Gmysx1j4FnQVA62cAWT3WIXmBaE
	 1oMIWo3Kw097qYy19b7GwYBCH22+6T1bPDdFUwt90iuPkmVizqkYi8uXcg68cDXMZX9O0
	 09e+WkmzHdDHFSGWw8MLl2zX00KIEaNfKeAocl2e/2/cZpW2o6AI8cs7Azmsfx2aJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=GCmglwDwL4F0mA42adb1Le+RQElN3Va8SUau71oShmU=;
	b=ZdCichA/s+uebbEFkOqJG19gCXy0d17UpCe/ph8WD8klxwRAjHc7Gxp35PDM9+aWdJrT
	 aIg6EoxLheMEpu3l6rD8NIcid/UlezUlw4moj46p3uGrsCjBKKxbnU6FX3mSbeJgA9/mH
	 uhqMSX6yvCBOuhWQV6dzHaadhcc+Uj8djpAbuDRbPLBB7kucAO+M3kumpLAOGv0+d2vkW
	 RHpZAZ0tALY8D6LCZKIwlosCeaBJ77xFZHqKDMQFstaN2T/x8HMa8ql/QVnAEbqvQptxu
	 G0TnkD7GGyRcSa0JMDtnxZykct5s0SOFIkvRLfIWmgXDbGm7Ddpgjmtlk0dG8XuebJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X6u+LSM/";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C229606A31D
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 13:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C229606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6u+LSM/
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14634f546so503646a12.2
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 05:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651275; x=1797256075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCmglwDwL4F0mA42adb1Le+RQElN3Va8SUau71oShmU=;
        b=X6u+LSM/Ai/4WRUQQIjL2qewuifYTh6gwSwkMkA/RIyr3kByYeHMHrfE1GLG0rKKeK
         0Iu78nZBBwkx6z3Fn0NNG7WrxGACWvHcBSJyhXdM8N2UjfwgR0mupYhWjryI50KXnGTs
         R0GgKJ2gmaeg7F8VnOlrEUf3L1VBLGvzcBQ4T8yZO6w+Bl+po+1lq1x1VE6VOkf4jB0B
         zcPmCohkW3Op6B1+RIIviNmXskBGPyT6gaKrCFT/8m3YIVFWuErRHqo4MasR+8oVQgJa
         489TCBzFCSA4yROZ1nfahXtgKC7BQqO11OenbG8ik1nbZAFaJkRmcZ5mwtj+C6mBmUiy
         fipQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651275; x=1797256075;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCmglwDwL4F0mA42adb1Le+RQElN3Va8SUau71oShmU=;
        b=ILxs5qKgkSDy0uSETvq3TiCSF9MhqyQ4sbR1BqhD9rXe+cS3Ku00MKRd7yU+2JBZFG
         sQykCIgMB3yYHJ+07TYkf3ELyZResDQNcVY2okR4u7HvbwF71DZR3A/heQE0n9idQkbq
         Z7ubwitdoeacd6QOrRgurVllxS1KLX4UIMTBrNslXWqHyK3rdnc0TtanOCUBsZvo7kpH
         SEKKP4+uU4mIGeP8lL5omXXXnABddSt74j1RrYEU9opLY2LC+WGleLG3Ra2VbJSTMdo3
         MDmlNiyqPkpc66zloX3Siax+YVaENgZPreifHb0u7zwTU72Dosq8kfbgvAJJgNyyva36
         b1Uw==
X-Forwarded-Encrypted: i=1; AL+hErFzGzH3Q7zQb6/NbO8NBKj1WAQeAGhYOQ3pTn8CWAQNhZNTmYQqpwro91rMeFdG7CBsrfrenNIR70AB3ilgaQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/vhBIJcV6hAW27zXDl6MxlX1PCSfJz4+Xb1o/7Y+MjwOIhAxjl
	GknYJuRGtDev0ZEu1/+/F59vUZBlRNmDXzzaBIGKoedBe4Zx+N9vTXzE
X-Gm-Gg: AZFdTZd9hNQd2vH/2a23gJxC3PkH7Q4W1scLQ6/vYXAqm2P6m3aXd6Wk6Cw/L/pZHFF
	DX489tiNHiRKVXF9pc3iMtl8Q3O44DDTh59/eLYU4xmGDvBqADuMVUyAmclVNPmwoPkG84/cjUb
	guIS6NHJcyJ/ugOfnFURdQxhKAZJsTre+Uj0Eq1U5zQk+bMffnru3HxDykf9XIq/oQZjzzTvyu9
	p3WStrjNTLDoKI4AiKYfTzoJCL6v/FE/0smZtdj8lCqNdTE710+kJlWWD1r5HRtqFVxYRUrFdwT
	t/iTiXtNhrLdhU2yjCbs4WWF1ON4iDAMaoAfEDytp2/mlcU1ShmW/vEyoSJUfiLVrDwXd/paV1F
	jNmxPxVuToGCJIfCW6Qn7kek0tBDvByFb5Y4KhHiD9gVnjZwqo0BjmtIafFdOF5QR145WaXL6jG
	q//nWGVV/X8XcA4Wu3qLFgWbhYOlQn/gurpaekSSr2IwjLoBcwILFYDqQEG5RknmR8Y+eNub83k
	Vft/ByvGGBdWfr3yapY339jygTA1sq5rLaue9XPDrOC7MGxUrHppc2md04aFI/R39+ijQx2aHzx
	fo6wZF9cm0M+wESRk8YOCFU1bQCHX0fzkfWyCXMk/LwCUxFiiyoicoTieE9lAcwN15jP7xT8RSh
	UcKJOXvkGOrdv1YV7tT0Pw84r
X-Received: by 2002:a05:6300:67c1:b0:3e1:a4ac:2d5b with SMTP id adf61e73a8af0-41561f2cd53mr11454238637.41.1796651274745;
        Mon, 07 Dec 2026 05:47:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5023626a12.26.2026.12.07.05.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:54 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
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
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH] rust: configfs: set the module owner of attributes
Date: Mon,  7 Dec 2026 21:47:38 +0800
Message-ID: <20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0007-c2a7695799d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Attribute::new() initializes ca_owner to NULL. configfs_open_file() uses
this field to take a reference to the module supplying the show and
store callbacks. Without an owner, an open attribute file does not hold
that reference and its callbacks can outlive the module.

Pass the module owner from configfs_attrs! to Attribute::new(), matching
CONFIGFS_ATTR(). Update the expanded macro example for the new argument.

Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs")
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0007

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

---
 rust/kernel/configfs.rs | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/configfs.rs b/rust/kernel/configfs.rs
index dbed72844b31..0c9d61c7a159 100644
--- a/rust/kernel/configfs.rs
+++ b/rust/kernel/configfs.rs
@@ -643,11 +643,13 @@ impl<const ID: u64, O, Data> Attribute<ID, O, Data>
     /// Create a new attribute.
     ///
     /// The attribute will appear as a file with name given by `name`.
-    pub const fn new(name: &'static CStr) -> Self {
+    /// `owner` identifies the module implementing the attribute operations.
+    /// Opening the attribute takes a reference to this module.
+    pub const fn new(name: &'static CStr, owner: &'static ThisModule) -> Self {
         Self {
             attribute: Opaque::new(bindings::configfs_attribute {
                 ca_name: crate::str::as_char_ptr_in_const_context(name),
-                ca_owner: core::ptr::null_mut(),
+                ca_owner: owner.as_ptr(),
                 ca_mode: 0o660,
                 show: Some(Self::show),
                 store: if O::HAS_STORE {
@@ -872,7 +874,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     static CONFIGURATION_BAR_ATTR: kernel::configfs::Attribute<
@@ -893,7 +895,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     const N: usize = (1usize + (1usize + 0usize)) + 1usize;
@@ -1044,6 +1046,7 @@ macro_rules! configfs_attrs {
                             unsafe {
                                 $crate::configfs::Attribute::new(
                                     $crate::c_str!(::core::stringify!($name)),
+                                    $crate::module::this_module::<crate::LocalModule>(),
                                 )
                             };
                 )*

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0007-c2a7695799d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

