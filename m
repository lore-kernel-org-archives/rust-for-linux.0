Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258243;
	b=MrXlD0dhjwDqnSqdXR2wjqgMK4jqIkYL7n510shClrPHPj+b1UyHWS0Mbxb1oZDofHHc
	 4t9yHZBgEc2rO3Oq1JAPdLKaS65vY5GbFl2JvPR9WRDKKq131Kh348ybtG9I/mddi2sUW
	 92qy+13fUEc3vH1K67ZiEI1RfWf6DpD41dVLB1MReWgUb5QFxdSOIFvAG2y1S71CZ1OMC
	 jjBPFbS+BrqQPWWE59ZGQOyq45WYHj6+dZqt5T6gnqPIQHZOsuUldN1EwLPephxf0GY7u
	 GJSKfwyzmFG/liVGxSmreJPPrcJ2LKliRRmj6J9sCeZpEJ9VaC9NeV9cIP2M291bXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=98tipYnpB9h9aaKsffUg/HWpayW1DS1eHXpEvlhppnY=;
	b=zvebfzvzAkmBKnqaH3p3PdZnR5QJrncGU875+ZMm1DGt55AlDUlmD3idc71gzWPV+Jsh
	 o52FCPs+J9m3HgZxN+D0AFc3yxNSFciQmwVYxCn96tEHHGzqYzPZ3NblTzTvrozpsKqeU
	 PdeT5roUyNJHc5hab6VtRt4dhX8BWOCgvfUjNP64rjlsdvpiANKIYvITePbhYIGHLeXh/
	 XDHYLfZfeGSFYkMQvtFyEjivYYxOvGQlIzEEMX7succmtaNZ1CrJ4Ks0W9fzU0jvfJrpf
	 Draelz2uj+kitHdmEuUJKXxa6t9DfmMhsHQPcHJ65Q7K7xv+HDHdpMMd2j3qPGoRNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVG4k+2H;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651C0606A339
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 651C0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVG4k+2H
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2536432f8f.0
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258241; x=1797863041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=98tipYnpB9h9aaKsffUg/HWpayW1DS1eHXpEvlhppnY=;
        b=LVG4k+2HjNL/e1zLwjYeYQVANOXUbjOT6a0AEDw3Xzl57Q3Hmovtl7sA9KzIaCvlQq
         aokd5dBj3o9DVnqOSyFqjy/OY6yYW2Tw9+YPGwecLrAsiEPLmCOZ+aQpwJAkhlYMH/Xi
         7Fj2eBfOaAn96PQcGQ6R/g1Uq9+E1dWH1zBKCSJnFRCiZXDbGn5/CaQoyMlSji8I2uis
         OzVgFbrIyTL1MqRdFxVM4Y3NED7sfvuzJOIdfzuDVgsgGWe5P/AIP0mcgL0K1o543+qW
         /grs8UcO1ocs7J7PijE1mJDnyhyrWrgX+p+bslBlj9eVpAj/g2kTRx/0noF2MimahtvE
         a38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258241; x=1797863041;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=98tipYnpB9h9aaKsffUg/HWpayW1DS1eHXpEvlhppnY=;
        b=LgdaWFQYyh1g4TM9xfxR596hJwGxkMplepupU1gKkqSJNWPYqSQO2Rd5wdjPNa5qg5
         LAzFtXtYYoQL6N734ZxMvk8lO6xchpr6B5qM0nxt0wuHT1YERbDCCdxsq9kfOM5dwYqK
         5aE3YawKgq2FK6GTlRWnDTLMYCa2Y2m8l8SeLk8cp3iw2yZshzCqCbkBwFjirgJ2VDkn
         XQnaYRKSXyWbEkeZ+iv3oE5ynmGIh9kg9Dhqxjt8r/EKkQGUzmThjQXWgkakVgF544Vr
         tCxowLjWgjgNmIO6IXuOtoPzJQDWN2TYw7w8Jc630CcpYYUCQPLyZpI2xo1F7I3aWI+p
         heAw==
X-Forwarded-Encrypted: i=1; AL+hErGYRGUfovq+SSG6ZBrsLVrASk7F9AyHwDvuZ6TnifPSC4us4vXYt1jtQgEEsvEIw3JWQ1xO3Pv28YI6RMEadg==@vger.kernel.org
X-Gm-Message-State: AB4q+uExR+ffnSYmEnChgCr+WB8cvl7mlOOHw4apRv9JHXaNjMwfTzek
	tRvrlvNX2XUCYgIdtsSIKgAAQvEka/LTM2jYkzwtDJNxR1HOhooudeIjkLOnJiQ3soIKCQ==
X-Gm-Gg: AZFdTZfSNoYGaBoRnkQZDSlL5sO3lZQQS5WJME2elfCH6zd8iyU8YwHD0WG6lqVAK3S
	7tOm5yGG4tx8THMyphjrruc9QswFBSrt6mj8QVTacQjCle/dcVzF/t24ZblD1cJ/P6fgHNzwFAO
	1mfeRr7CE1mOWIAj8vYAxgcVQBu6ZLdadFNDmQ894h0/c1gYYEDyzBqWU6Jt4fk93J+p0YL9hMv
	PVleSuTAgqw3Fy75ZvMOTmw87OJhuSsDYrhy2RyCCb6k+K7XVL+Jy02BTz9ixjSlx9D9rD5D6UN
	vkyEqNT0a4EW8ysQJwKmi1HcEtM+FErIoGZIw1vT1lvEnpIRNyh6VVDiXJo/V2jOocwAg4aJNqd
	Vq7IH9MuJphXRihBVHBX4QjyHZEBW5hry2nRjq1gWOYJ3B/5gHN8Eddcd1RQAPp42Dy//9JRj7d
	Dg7h/Zw6g+0vyBAuarFy+zxC0t/x5u5zWCFU00rptRJFAqxDuwn1WaWuUSWHCqWqYJz0EhQmE0X
	QTDwA0AGpmLckkwVHGwEQWiLMOBucLFfOAeoLIt55hBKnEeGu03E+o0y5IhS3skDl+PSwyunJMc
	7E46AxC/URPdfkoiJsQD31e8Naw/37mlrxlIrJRqQBV+ueWz/Trrre24172O8nfHlPA=
X-Received: by 2002:a05:6000:2484:b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e55824026dmr9559149f8f.16.1797258240680;
        Mon, 14 Dec 2026 06:24:00 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm11000448f8f.2.2026.12.14.06.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:24:00 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: device: property: mark trivial FwNode wrappers as inline
Date: Mon, 14 Dec 2026 17:23:57 +0300
Message-ID: <20261214142357.1678-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

When building the kernel with CONFIG_RUST=y using the kernel.org
llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
trivial FwNode and FwNodeReferenceArgs wrapper symbols are emitted
in rust/kernel.o:

  - FwNode::is_of_node
  - FwNode::property_present
  - FwNode::get_child_by_name
  - FwNode::property_read_bool
  - FwNode::from_raw
  - FwNodeReferenceArgs::as_slice
  - <FwNodeReferenceArgs as Drop>::drop
  - <FwNode as AlwaysRefCounted>::inc_ref
  - <FwNode as AlwaysRefCounted>::dec_ref

These methods are thin wrappers around C fwnode_*() functions or
trivial field accessors (the six C wrappers compile to 9-byte
endbr64 + jmp trampolines). Mark them and the remaining trivial
accessors (FwNode::as_raw, FwNodeReferenceArgs::len, and
FwNodeReferenceArgs::is_empty) as #[inline] so callers invoke the
underlying C functions directly.

After applying this patch, none of the symbols listed above are
emitted in rust/kernel.o.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (c8346416f) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
LLVM=1 CLIPPY=1 build of rust/kernel.o and rust/doctests_kernel_generated.o
all pass with zero warnings, and all 9 trivial wrapper symbols listed
above are no longer emitted in rust/kernel.o.

 rust/kernel/device/property.rs | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/rust/kernel/device/property.rs b/rust/kernel/device/property.rs
index 5aead835f..f4690a78d 100644
--- a/rust/kernel/device/property.rs
+++ b/rust/kernel/device/property.rs
@@ -44,6 +44,7 @@ impl FwNode {
     /// - They relinquish that increment. That is, if there is only one
     ///   increment, callers must not use the underlying object anymore -- it is
     ///   only safe to do so via the newly created `ARef<FwNode>`.
+    #[inline]
     unsafe fn from_raw(raw: *mut bindings::fwnode_handle) -> ARef<Self> {
         // SAFETY: As per the safety requirements of this function:
         // - `NonNull::new_unchecked`:
@@ -59,11 +60,13 @@ unsafe fn from_raw(raw: *mut bindings::fwnode_handle) -> ARef<Self> {
     }
 
     /// Obtain the raw `struct fwnode_handle *`.
+    #[inline]
     pub(crate) fn as_raw(&self) -> *mut bindings::fwnode_handle {
         self.0.get()
     }
 
     /// Returns `true` if `&self` is an OF node, `false` otherwise.
+    #[inline]
     pub fn is_of_node(&self) -> bool {
         // SAFETY: The type invariant of `Self` guarantees that `self.as_raw() is a pointer to a
         // valid `struct fwnode_handle`.
@@ -97,12 +100,14 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
     }
 
     /// Checks if property is present or not.
+    #[inline]
     pub fn property_present(&self, name: &CStr) -> bool {
         // SAFETY: By the invariant of `CStr`, `name` is null-terminated.
         unsafe { bindings::fwnode_property_present(self.as_raw().cast_const(), name.as_char_ptr()) }
     }
 
     /// Returns firmware property `name` boolean value.
+    #[inline]
     pub fn property_read_bool(&self, name: &CStr) -> bool {
         // SAFETY:
         // - `name` is non-null and null-terminated.
@@ -201,6 +206,7 @@ pub fn property_read<'fwnode, 'name, T: Property>(
     }
 
     /// Returns first matching named child node handle.
+    #[inline]
     pub fn get_child_by_name(&self, name: &CStr) -> Option<ARef<Self>> {
         // SAFETY: `self` and `name` are valid by their type invariants.
         let child =
@@ -322,6 +328,7 @@ pub enum NArgs<'a> {
 pub struct FwNodeReferenceArgs(bindings::fwnode_reference_args);
 
 impl Drop for FwNodeReferenceArgs {
+    #[inline]
     fn drop(&mut self) {
         if !self.0.fwnode.is_null() {
             // SAFETY:
@@ -336,6 +343,7 @@ fn drop(&mut self) {
 
 impl FwNodeReferenceArgs {
     /// Returns the slice of reference arguments.
+    #[inline]
     pub fn as_slice(&self) -> &[u64] {
         // SAFETY: As per the safety invariant of `FwNodeReferenceArgs`, `nargs`
         // is the minimum number of elements in `args` that is valid.
@@ -343,11 +351,13 @@ pub fn as_slice(&self) -> &[u64] {
     }
 
     /// Returns the number of reference arguments.
+    #[inline]
     pub fn len(&self) -> usize {
         self.0.nargs as usize
     }
 
     /// Returns `true` if there are no reference arguments.
+    #[inline]
     pub fn is_empty(&self) -> bool {
         self.0.nargs == 0
     }
@@ -361,12 +371,14 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
 
 // SAFETY: Instances of `FwNode` are always reference-counted.
 unsafe impl crate::sync::aref::AlwaysRefCounted for FwNode {
+    #[inline]
     fn inc_ref(&self) {
         // SAFETY: The existence of a shared reference guarantees that the
         // refcount is non-zero.
         unsafe { bindings::fwnode_handle_get(self.as_raw()) };
     }
 
+    #[inline]
     unsafe fn dec_ref(obj: ptr::NonNull<Self>) {
         // SAFETY: The safety requirements guarantee that the refcount is
         // non-zero.
-- 
2.53.0.windows.1

