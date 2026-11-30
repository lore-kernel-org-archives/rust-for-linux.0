Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057111;
	b=tu18FuHbUaQBt3FW6qNm/hYE/1MibHMN7Mctkc6ApclxV6ANgZWnckz24TL3+9UxMZ9p
	 jOZS80dpvNdYHlrz4SstW5JRUXKFom9en9OEb6SA+6mAIOeHMkD8rq7Wx8ne6SBF/zWKM
	 ulKjyW1zT9OhS6FarzB2wcS91pxqXhUhCrH0ZtanMt8jOGxpoNibpMULWoQ8tIgPHbQUg
	 u0X0Aad3xlVR2I2LhoaIRenQjKe+gEfEWfmSWRld/u63xCZ+JeyDAmpsu1eRepc+XHRCv
	 CSer59qt62uN+rJ1Rd8ZzHQfIXDtm+s9kYopuqFZGRbkuTm2MDCmXo6nBelt28XN+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057111;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VKhZUPWmtAIbMobBKxMkR7280VKEIrgiYYuUsikrCQw=;
	b=k92HUvl+xmSRm1ijvCt+aDVP6uCBe076NoOTNRy4zauxzsNuR662vpGf0ZM4+3iuTHCS
	 dshXFhuh7Q+wUGQN0yP9xmnJ7vP3/bH15DEgmyt7O3a/S/XbLcX2ywHFDXhOGu3kvZbct
	 VGgpghZzzPSYZW67PKN/uxMNHOd3m03Vjob4cIep+dR1dKlHrIAJTNkOQ3b39cKoYNP8F
	 I9kFytgqDlKspjUbs8Rr3iC+UvjJTNbLDKZX/+8SgHCn+ANRV7Zj7j0+rYJKESQJcjiD0
	 7Ips3kdt6dJJfvo8vFB8cytFF74VCq99r1uBn01PeYgarZ0kLIm9APLV5dXu5aJKmLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFzRUCT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B57606A69C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 16:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFzRUCT3
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF30A1F00A24;
	Mon, 30 Nov 2026 16:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057110;
	bh=VKhZUPWmtAIbMobBKxMkR7280VKEIrgiYYuUsikrCQw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CFzRUCT3UGD53mNDSOlkpd64GbOk6odUkl4OyDhhFIpkPSiTkJeuwpTj41WWdqZBB
	 ysOLbZLdS252RdZilYM2Cv+b8P3QsuyAIu6cHY8nKy0i/P6/9tF9puYwaVyCksKOoU
	 qlieSi6gjQSZusYXtg/CL5Lj2AfHJzmaSCN8cjuqvxul88WRYoTS+GhN+UdAV67n7i
	 JmOwmevjRzSO4/JAu1GNqIlu+1F31iWG5VniZXDJ3YGnem5LUOoeCwOsnqmjjLgNNH
	 7fBMv7uWvz3pk44qNHoEBvacMD5GtOd/M1MxdX3kE/N5Z1qqjPOmrViVcA70+j3HAC
	 OYX9M6a4PwmPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 223674E951;
	Mon, 30 Nov 2026 16:44:59 +0000 (UTC)
From: Gary Guo via B4 Relay <devnull+gary.garyguo.net@kernel.org>
Date: Mon, 30 Nov 2026 16:44:47 +0000
Subject: [PATCH v2] rust: macros: drop underscores from `#[optional]`
 methods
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
Message-Id: <20261130-dev-optional-v2-1-c29e08707002@garyguo.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOSw6DIBBAr2JYl1Zo6qer3qNxMcBUaSwYQKIx3
 r1g112+yZs3sxGPTqMn92IjDqP22poE/FQQOYDpkWqVmPCSV4zxiiqM1E4haTDSWwlC8hrLSkq
 SViaHL70cuWf3Yz+LN8qQG9kQ4JEKB0YOeTRqMy/U4BIuH/ABXXYG7YN16/FTZLn153xklNEWG
 3WFpqxVKx49uLWf7dlgIN2+71+AYLi14AAAAA==
X-Change-ID: 20261126-dev-optional-50abc27e06cc
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057098; l=3988;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=h9CbLO72C485MlEo+R/pDfMd6Wvnpa7Oi7RWiWYIN1w=;
 b=xr1ZsDs38KyR885W82VZTZL3CDZBHgNAy5m0HXhbeA3dNU5jKyir4umGJizFA2gPnlDCjveNB
 b8aBHNaSqeVD0IX/5xE/mVqBIexeICJrPpxLeWrkudLTI8iwT0vOM+V
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-Endpoint-Received: by B4 Relay for gary@garyguo.net/20221204 with
 auth_id=11
X-Original-From: Gary Guo <gary@garyguo.net>
Reply-To: gary@garyguo.net
Content-Transfer-Encoding: 7bit

From: Gary Guo <gary@garyguo.net>

In the `vtable` macro, `#[optional]` methods do not have a body, so they
should not require underscore-prefixing the function parameters just like
mandatory trait methods. Add `#[allow(unused_variables)]` to make
underscore unnecessary and drop the prefix from existing users.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://lore.kernel.org/rust-for-linux/CANiq72neqitKHftQ9UVJaKLkcUdX8uAWLtoE08-G784mqX+H9w@mail.gmail.com/
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Gary Guo <gary@garyguo.net>
---
Changes in v2:
- Also remove prefix from compat_ioctl (Sashiko)
- Link to v1: https://patch.msgid.link/20261126-dev-optional-v1-1-9e8d3a807d9b@garyguo.net
---
 rust/kernel/miscdevice.rs | 32 ++++++++++++++------------------
 rust/macros/vtable.rs     |  2 ++
 2 files changed, 16 insertions(+), 18 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 900676ea6bbc..3a672f4ac914 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -179,18 +179,18 @@ fn release(device: Self::File, _file: &File) {
     /// `vma`.
     #[optional]
     fn mmap(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
-        _file: &File,
-        _vma: &VmaNew,
+        device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        file: &File,
+        vma: &VmaNew,
     ) -> Result;
 
     /// Read from this miscdevice.
     #[optional]
-    fn read_iter(_kiocb: Kiocb<'_, Self::File>, _iov: &mut IovIterDest<'_>) -> Result<usize>;
+    fn read_iter(kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterDest<'_>) -> Result<usize>;
 
     /// Write to this miscdevice.
     #[optional]
-    fn write_iter(_kiocb: Kiocb<'_, Self::File>, _iov: &mut IovIterSource<'_>) -> Result<usize>;
+    fn write_iter(kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterSource<'_>) -> Result<usize>;
 
     /// Handler for ioctls.
     ///
@@ -199,10 +199,10 @@ fn mmap(
     /// [`kernel::ioctl`]: mod@crate::ioctl
     #[optional]
     fn ioctl(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
-        _file: &File,
-        _cmd: u32,
-        _arg: usize,
+        device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        file: &File,
+        cmd: u32,
+        arg: usize,
     ) -> Result<isize>;
 
     /// Handler for ioctls.
@@ -215,19 +215,15 @@ fn ioctl(
     #[cfg(CONFIG_COMPAT)]
     #[optional]
     fn compat_ioctl(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
-        _file: &File,
-        _cmd: u32,
-        _arg: usize,
+        device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        file: &File,
+        cmd: u32,
+        arg: usize,
     ) -> Result<isize>;
 
     /// Show info for this fd.
     #[optional]
-    fn show_fdinfo(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
-        _m: &SeqFile,
-        _file: &File,
-    );
+    fn show_fdinfo(device: <Self::File as ForeignOwnable>::Borrowed<'_>, m: &SeqFile, file: &File);
 }
 
 /// A vtable for the file operations of a Rust miscdevice.
diff --git a/rust/macros/vtable.rs b/rust/macros/vtable.rs
index 981ad2e49647..aa41cb2f3ba9 100644
--- a/rust/macros/vtable.rs
+++ b/rust/macros/vtable.rs
@@ -79,6 +79,8 @@ fn handle_trait(mut item: ItemTrait) -> Result<ItemTrait> {
                 }));
                 // Ensure that the function is never code generated unless used.
                 fn_item.attrs.push(parse_quote!(#[inline]));
+                // Injected default implementation does not use function parameters.
+                fn_item.attrs.push(parse_quote!(#[allow(unused_variables)]));
             }
 
             // We don't know on the implementation-site whether a method is required or provided

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261126-dev-optional-50abc27e06cc

Best regards,
--  
Gary Guo <gary@garyguo.net>


