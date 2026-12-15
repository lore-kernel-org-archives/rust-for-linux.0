Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345159;
	b=emWy6IhrwlAcSlEzSGTaFdMSVCX+4xqnCMZLpAqkU3IVoA8l4U6uS/YDd98JIDcAcm4c
	 a/sH0moORNL1LKSaU6ES9WmD3o28k/gmsqsp0yQVwJ3BvzZ8f5Y2NynvyUeCgXZkC2foN
	 YcBeygXNkmiPBktcF/d82lpvdyAcX0LehP8/4onqoD3b7muFx3NfHfCUmsJvdPPlRg7/l
	 v88VH+CHM3KODxXpMS96OFnLrK/lXyQrkE0B+CJ7LG+CQqRH1mzy8eGQ6tW2g/Ov1rLbe
	 G6fsKURZE8WioGJiE21rguTotnwV9uVEdx+3w2NmRhfjTXtAmNql0h9xxEpYW4pnEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XmL9bkbeEAeB0NVsb0bEoqA2YEizOCeHCn2ZpIsNcNs=;
	b=C7lF9p8ijK+CHY6V7VDmh6lIdg0kzOWNV9z5YJkeNq47zzHTbFHFH8vm/8AgHtkTSbm/
	 U9hWD9pASfM+Oq+ED5q5gK579C5Cv9MYEXKyXh23wTaz2cvICz+X1T3auBCvLBpQtgGcJ
	 HGA+6vCKHBeXDGK5uYsGdLOI3zV6ydKbTGbEKRyk5wkPKIaWc2DVOklN2yrBRlB6CaVYI
	 pRaS8yNgvlNIWbO8nPkWj9SXOP0BiwSfWF5ON3Qea4ABiDfG8N7rjMTPnPNJg4QAGF0HB
	 5RjTvJM+/4Pvc7Ap+UDr6bRFa9XgPOaYc7arT3sc0rTV9AFoOn0efp94bxZ/q5nCnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RqUTfY7l;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422C6606A32D
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 14:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RqUTfY7l
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c55d3b13b11so107099966b.0
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 06:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345158; x=1797949958; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmL9bkbeEAeB0NVsb0bEoqA2YEizOCeHCn2ZpIsNcNs=;
        b=RqUTfY7l6MZKj8Cxj2lJAQ3JjRaepQJATLAR7+ouWI5XXY2T9PbiKslCpq4y3+h4Nx
         4BS/FrwQoWEEtRNDkBEacXoa860iOjRkTWH4aUhzSEofRae/XcM3FdRngnBIMZW1lOb8
         j4OBwfzk0ig6DZziti9JqpOqQ8e84Hn1aHXE4G390TMPReFBxDkQRSlMlw6r6RFMXLuC
         aYkJFeP28jemioMI8eepfPNvM923/a1y5AGrKVv6sgURW9uA7YUWBP+4arZ6hE5fqgB4
         WU4OG8u0c4sVamjWHP8SgiP8QWpSbuWAMDwfN3rhVaMMJoO3xJGqNC4neUi3yMVjunVz
         LtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345158; x=1797949958;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmL9bkbeEAeB0NVsb0bEoqA2YEizOCeHCn2ZpIsNcNs=;
        b=uqgmmACIs6Fj+LblxDOce+QELnAHsQnIQFHfKXycJgL48QQQ5jyk0gKRnaTFjkYxDe
         EDi/q7C9QhX/Q6heyDatj2PYAkO4zCeKB4bNv7ukqt/xeu55DuMGLdmryEyMT85b5PVC
         sAxcIgNUGYgzjp/bDJRN39vSAfP1PCja1Z/IrOzvqE/OIpp6BC5lGT0Ucg0vg3DMMjXT
         207iqTHfdwoDWRSYNAWy2MHBOGCFlzv8pdJDzlcFBQiB6CRB8reTzzCzF1qsAv60CBcp
         lN470IwAQOncjOMgcDtElMd6pPQtX5H4kx5l4mZcD1FN9tnwxEAwCyNCgZfkmezxTdW6
         kIkw==
X-Forwarded-Encrypted: i=1; AL+hErEnSbIEr0XtGYgQiDs3jC7x8pk7oFMgpQAWLUSfeaMy5IawnrjDtlIb6dK9exIEqTQJCKPOfsjxU2MwhTIM5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9S1wM1Y1qgRTnSm7NH2mSusYHxl47eG4C6y1RRCUwNEDYnUKma
	DawRCp4D7S+tX0DY+VGYx5q4WDYDpddxELCE1O0rNl9UVtEyzeRWT6AbIdQwy+zXZ4DTB+2Ldup
	wunuO8Cd8/XRdrETfJw==
X-Received: from wrpz1.prod.google.com ([2002:adf:f741:0:b0:4b7:fd6a:1010])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:b04b:10b0:c52:7180:8abf with SMTP id a640c23a62f3a-c564b366549mr146600566b.49.1797345157619;
 Tue, 15 Dec 2026 06:32:37 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:25 +0000
In-Reply-To: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3934; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=T9ObRkTF3vJ1/hGyl4TYsxPDPREQvR9FQFrhF7mAk+Y=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU9+TIsKM4DVGGPsYLCOtQEnmMmuZNlD5esRI
 bexhBR4kxWJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFPfgAKCRAEWL7uWMY5
 RpmND/91q9vu/CZOKt4BUoEULZcS84iNZElamlRmyamrfKBQu42WsN5heRFP4+Ct3QygdHOFwEX
 Iqgap4tIedRuF0AlyA3RKly/nxAYE+rZR2Ktof9qjtrcic+y2D5fWfe9JLXew0b1L3gJViknQ0/
 Rf5g0jLLgsSKa11HgIlDH0qoINF+Ucs7DCZZKJ6jGQ9u7k0xhV9IGNhuRCFt3nIVHvWKVie0mFT
 HaIlJpu59Z9k6l1am8nR3W2bTRX+nsKYZjzD8k7iD7FojkTJtctm377yAc7LnuOvhlPrY9Yq0Pq
 YTwGgwCPzoyGmUE4GT+K8zqb+8sfTfxzEh44lnmGcBM1mlr8/XJwuvc9VewNVjTU6wGLa9DA0CT
 rJhSVgvkgIjb03aDnwET6rkApCylC2xMjPdYzkWKSC0ev5iKV+dsh121trnmi+QK+b5oxeTiO42
 lClmS31Nl3HlQTrGV8hOkndost2x9QMNEBTEEm7C2/xy97sA4unFNSuR389TBY9d04OcO1WIJoq
 bMLYqwscBXZYXmFV/aDGK/SNW64fc3Tt9cO+qL+rua/cKEiVTZkZpKJwxrGBLSO2idyo8K7QwT1
 +Q/rZSPPoHH0oce3lEOlNi0XOBDPs0xKEXgmfPB/EzAyUdIE3FCkKWzAFHS9IzRacYjpGhnyYEL 9c840NzeJwjgJSw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>
Subject: [PATCH 2/3] rust_binder: use KVVec for debug_print() snapshots
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Process::debug_print() currently snapshots a process's threads and
nodes into `KVec`s, so a process with more than 524,288 live nodes
exceeds `KMALLOC_MAX_SIZE` (4 MiB) and triggers `WARN_ON_ONCE` in
`___kmalloc_large_node()`. Thus switch to kvmalloc().

Even with KVVec, `all_nodes` has no hard upper bound, so an unbounded
snapshot could exceed kvmalloc()'s INT_MAX (2 GiB) limit and also
iterate indefinitely while holding `self.inner.lock()`. Thus, cap both
`all_threads` and `all_nodes` at `MAX_DEBUG_PRINT_ITEMS` (65536) and
print a truncation notice when exceeded.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/process.rs | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 25de88492afe..1089d71478ac 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -606,12 +606,16 @@ pub(crate) fn debug_print(
         seq_print!(m, "proc {}\n", self.pid_in_current_ns());
         seq_print!(m, "context {}\n", &*ctx.name);
 
-        let mut all_threads = KVec::new();
-        let mut all_nodes = KVec::new();
-        loop {
+        const MAX_DEBUG_PRINT_ITEMS: usize = 65536;
+
+        let mut all_threads = KVVec::new();
+        let mut all_nodes = KVVec::new();
+        let (threads_truncated, nodes_truncated) = loop {
             let inner = self.inner.lock();
-            let num_threads = inner.threads.iter().count();
-            let num_nodes = inner.nodes.iter().count();
+            let raw_threads_count = inner.threads.iter().take(MAX_DEBUG_PRINT_ITEMS + 1).count();
+            let raw_nodes_count = inner.nodes.iter().take(MAX_DEBUG_PRINT_ITEMS + 1).count();
+            let num_threads = usize::min(raw_threads_count, MAX_DEBUG_PRINT_ITEMS);
+            let num_nodes = usize::min(raw_nodes_count, MAX_DEBUG_PRINT_ITEMS);
 
             if all_threads.capacity() < num_threads || all_nodes.capacity() < num_nodes {
                 drop(inner);
@@ -620,22 +624,28 @@ pub(crate) fn debug_print(
                 continue;
             }
 
-            for thread in inner.threads.values() {
-                assert!(all_threads.len() < all_threads.capacity());
-                let _ = all_threads.push(thread.clone(), GFP_ATOMIC);
+            for thread in inner.threads.values().take(num_threads) {
+                let res = all_threads.push_within_capacity(thread.clone());
+                kernel::warn_on!(res.is_err());
             }
 
-            for node in inner.nodes.values() {
-                assert!(all_nodes.len() < all_nodes.capacity());
-                let _ = all_nodes.push(node.clone(), GFP_ATOMIC);
+            for node in inner.nodes.values().take(num_nodes) {
+                let res = all_nodes.push_within_capacity(node.clone());
+                kernel::warn_on!(res.is_err());
             }
 
-            break;
-        }
+            break (
+                raw_threads_count > MAX_DEBUG_PRINT_ITEMS,
+                raw_nodes_count > MAX_DEBUG_PRINT_ITEMS,
+            );
+        };
 
         for thread in all_threads {
             thread.debug_print(m, print_all, hashed)?;
         }
+        if threads_truncated {
+            seq_print!(m, "  ... (more threads omitted)\n");
+        }
 
         let mut inner = self.inner.lock();
         for node in all_nodes {
@@ -644,6 +654,9 @@ pub(crate) fn debug_print(
             }
         }
         drop(inner);
+        if nodes_truncated {
+            seq_print!(m, "  ... (more nodes omitted)\n");
+        }
 
         if print_all {
             let mut refs = self.node_refs.lock();

-- 
2.56.1.987.g2ec0ab4260-goog

