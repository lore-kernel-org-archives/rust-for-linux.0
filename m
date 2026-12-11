Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994452;
	b=uCUfHgJLY907yrqZTKoA+6KuP+6a0ZTyC9jBTz0LUMonFsDzfhKky6wNdA3pP7Gjw9xc
	 i0EHYW+zqi4zK2ngL9cpD3itlPLWWIYX1aAuSOO90k+N8KuBDA1v9NfvxQZSzskd0Jnc5
	 mH5IItk5sFCGJ21RPmxarNGK/nDyLTFKZI4XBOzz4ktLtGY3LWHquDjvOktcYk+olzHhR
	 nT3Glg24g1ZE4bIjVYJDB8WrRZOA17PkSxhVdZcMqXg6CHIVdj8GFy2hzSE3fLB0qdwZo
	 V4kux1d2YYlWDwOFuoHCo7DsohfHvEneqNQD/U4wqBMGBLBEV4qjM5/IlXqAn9JEvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
	b=35cf3iKxnX/3kRb4qKuLPPHqtnRsLljtnTtqX2MSTH46FBi7jp5cMqyMTsI+h1V+hd0E
	 jDdthZsYcYBVU1o2VlulEHZ8YExqUOpN78rRr037R+fd03dEpTqTs1WJS2W9V8YHQPdDm
	 +VBR75bKSftVQBGj4BUDjVUiZ9iumvdDBSVAzqjLmnZTgRn3HpDzRr49itmua06yUpXBc
	 +E5XCQGyI7SDthJQZ0QDmCtcEU4W6hHSEnE60QSlnewdWdBvMsmtb4Es5Gk5/W4FdTJR+
	 8NH38I2nf5xI65KTxgcbYzuESkK0U1oTKqL9IPiFRXEAprzD0lRbRiIf/z0BaCUhW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvVNiu0K;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42908606A327
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42908606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvVNiu0K
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc751eddf25so614368a12.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994451; x=1797599251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
        b=fvVNiu0K3J1WD+tWXl/A4rjFIAlzSBwRmTR+rLb1P46kemVic+xaJ4IW/EUgDMKUMj
         tI/2zCNSZ2B2J7/P5UYxXwcaJUxXog+aKgPIRDKb8S45MNvPpiFB6OfY6Cn91Sr0ugxJ
         1VuF+GsPZC03oAMpsTq7pbKt+Dx+h9OYFIfPWhhSkJJkHjBYHZEFrpGNFBuU2U6cgL5w
         iV5LtYnGE8+VUqLoQ3NlrhUd1B98c0pwwZ4ugdrD+FpfhW7CEAJQ4HS2eT9sJLA/rvOq
         R8AroF5rggMasYsCSNhChrxevVG5j+yfxP6rMGfZWXuWyBd/pczoWtWEu4fEd8dwMXHu
         vw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994451; x=1797599251;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
        b=s1ZEok+aNUwgVreQY6U3ox27umMlAQH/fMWBcvpS9ibiTgAkco+QpipOMhvjKtsTiY
         1jOEw7oZMabZBbFPN03iLmp9XLGHyANuvmwGMIqKa/NzXh3hHwjchlUGQWDGHgugK1X2
         OXwj0TZZfw18xFwPom/7TsW/nlBf2Zl1UvjokS/RGJ59mwKJEstTSe7UB072i7jgdMnV
         tCwHbhmvphsZqcXc/XJuPAVC0wRvpyAi65to0v7OFpM9n3fI7REEeZlw8eygxdjbhhfw
         ulxnXDQLEsXRz+jrw+duQa/mgHIoc218j5AenyA0KYwrusp1RNg8b0ggua7DNdeVQxIU
         TGDA==
X-Forwarded-Encrypted: i=1; AL+hErH7iDLc4zUMDGsGem719fncLgXIYXapcelTbTl4KwfV7uim3cgeSx6An3utczhgWod6mV/Ty9zqrRi6uaFLHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnP1w4Mlz1/QduXEiGVGA2ThJ8doU3/KcsQEPaXIfnHMRDXepS
	aWiM+qdB8FeXI9ZokA6TgLS1SGPO6J7EtdE7Exmt/nqv1+hl717O3wck
X-Gm-Gg: AZFdTZd73YLFCLAIcv6FhnCMw9o2brm+yFmFNfQTrv991aqJ/IDC7DCB5QbVDc8ATa5
	dudjcJgDC8hU8xl5gHN2ZpnQH/thZp5AIqpZD6o68FF2Upcz9zK6WRrJJfRGOVlU7UpzGsaFfBY
	YtSaWZ4BRcLkFvwvndiTjtJWefKH9iLvvLXGsnQVICYuFGXD53nnmA3gSN9VZPyXjvu7YhULYqF
	MH2eIsqHJH08epnMmhCHwWfpuH7G1OjQuY8ek5NyLGrPyymoWEpmRNS8FTglh7umSaMJ/+5FNIZ
	Q5w/GHuLKKQnz2rqvneFjnePB1OYU3NdOPzpP/iNJyEc8XR5eWWtWD4cFmBYJVSK5JUQbdgPDSE
	PlWV8R4sH1mx1lw/QLE7Y9YhFFU3e/aZAQm3fqaBDdvEwRB+34tbhIFOqIKp6eQxlnEhmkdlWqA
	PDtNNdA1rLAjOZNX9l3sIYQPQx86GVXOfuq3RQE2IQJBwPSDTr8KYnnfcooa3dvzazEci8vM7Ql
	W8w6ipO7VnHGcGiph+jtp+RUmvqOZ6oiD83sbNyFk1yVEFZ31Utr7QX881N/MfybH1vMcz+wv3z
	GWm340sfSy3bV0vCfmYBOwV12283WfDqFipLvmFT+zvUtDOcPiXnOEZGc17jnzOCBmyoMZh5fq2
	gWGDAWjNv6vq1iXhwI8FS0e7SVTzsTnNlO864z2JRtA2e9IA=
X-Received: by 2002:a17:90a:fc4d:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8ba1c72femr2402277a91.4.1796994450600;
        Fri, 11 Dec 2026 05:07:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm3729877a91.5.2026.12.11.05.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:28 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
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
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: report oneway spam once per low-space episode
Date: Fri, 11 Dec 2026 21:07:17 +0800
Message-ID: <20261211-binder-review-22-v1-1-aa188146e6d3@gmail.com>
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
X-Change-ID: 20261211-binder-review-22-a0ccfbbdee15
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The array and tree allocators flag every qualifying oneway allocation
while async space is low. C Binder keeps a per-buffer-pool flag and
reports only the first detection until a later async allocation
observes at least ten percent of the total buffer size free.

Keep that flag in RangeAllocator and filter successful allocation
results there. This preserves the flag when the allocator changes
between empty, array and tree representations. Apply the filter once
after representation retries, and leave the flag unchanged for failed
reservations, allocation retries and synchronous transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0022
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Five source-derived host checks cover repeated detection, rearming,
synchronous allocations, allocation retries and representation changes.
---
 drivers/android/binder/range_alloc/mod.rs | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/range_alloc/mod.rs b/drivers/android/binder/range_alloc/mod.rs
index bb6e0ec9650e..d660945521fc 100644
--- a/drivers/android/binder/range_alloc/mod.rs
+++ b/drivers/android/binder/range_alloc/mod.rs
@@ -110,6 +110,8 @@ fn endpoint(&self) -> usize {
 
 pub(crate) struct RangeAllocator<T> {
     inner: Impl<T>,
+    /// Whether a sender has already been reported while async space remains low.
+    oneway_spam_detected: bool,
 }
 
 enum Impl<T> {
@@ -122,6 +124,7 @@ impl<T> RangeAllocator<T> {
     pub(crate) fn new(size: usize) -> Self {
         Self {
             inner: Impl::Empty(size),
+            oneway_spam_detected: false,
         }
     }
 
@@ -150,7 +153,29 @@ pub(crate) fn debug_print(&self, m: &SeqFile) -> Result {
     }
 
     /// Try to reserve a new buffer, using the provided allocation if necessary.
-    pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
+    pub(crate) fn reserve_new(&mut self, args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
+        let is_oneway = args.is_oneway;
+        let total_size = match &self.inner {
+            Impl::Empty(size) => *size,
+            Impl::Array(array) => array.total_size(),
+            Impl::Tree(tree) => tree.total_size(),
+        };
+        let mut result = self.reserve_new_inner(args)?;
+        if let ReserveNew::Success(success) = &mut result {
+            if is_oneway {
+                if self.free_oneway_space() >= total_size / 10 {
+                    self.oneway_spam_detected = false;
+                } else if success.oneway_spam_detected {
+                    success.oneway_spam_detected = !self.oneway_spam_detected;
+                    self.oneway_spam_detected = true;
+                }
+            }
+        }
+        Ok(result)
+    }
+
+    /// Reserves a buffer, retrying after changes to the allocator representation.
+    fn reserve_new_inner(&mut self, mut args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
         match &mut self.inner {
             Impl::Empty(size) => {
                 let empty_array = match args.empty_array_alloc.take() {
@@ -166,7 +191,7 @@ pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<Rese
                 };
 
                 self.inner = Impl::Array(empty_array);
-                self.reserve_new(args)
+                self.reserve_new_inner(args)
             }
             Impl::Array(array) if array.is_full() => {
                 let allocs = match args.new_tree_alloc {
@@ -185,7 +210,7 @@ pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<Rese
                     TreeRangeAllocator::from_array(array.total_size(), &mut array.ranges, allocs);
 
                 self.inner = Impl::Tree(new_tree);
-                self.reserve_new(args)
+                self.reserve_new_inner(args)
             }
             Impl::Array(array) => {
                 let (offset, oneway_spam_detected) =

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-22-a0ccfbbdee15

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

