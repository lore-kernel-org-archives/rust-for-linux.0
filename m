Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934049;
	b=tHBUKaUti8WZOQEt5chDB5zShnAbsm+j+IC4Xbm+6nbkjsV+TIKHFssOAa+/WzV4qoFa
	 maYQjo4ohhpOBp9mK3CGq2FkvKwKAHGC2q82ekzcoYTPjW4ZMlEtPvpmzXyC3RHzgnAZb
	 L7qIoA4LX2liEE+nL35adTVBC5+C9DSnPz4pUlp4+YMHWQJklpKyJ17h3vN+9HJkkOMrj
	 gUAMJZoyS/k9Qls7iMT+JL3i6I8I2kJhW2dS72cf1m84OZZpcx9ea0QZX+C4J6LsHSs2a
	 QNQSld3RFQW5DQqYLpzdZmD9u4gC3JxliiZL6Q4FMR6C18kGILofO3/Vpz7MAUTeCpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934049;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8LDwzcoTQqDsUgGrQ1yu6R3YLjHZ7pBJtih5oWY4xJE=;
	b=kQ4RTlM6e2vY7okklJzVbJWBdCk686RxS2xqgOJIHg+CvuQpDQ9vj4VryIiTQFhEnj33
	 jjS7Gw9AASxzG9NCLpe5iSNqw8lEmsDzJbOAZYatf044Zm7Au4el+cYAdeeMb6rU9VrNf
	 ilwt7nfK+nzmhlAtV0yfIGVClIeqD3d7OWOngV0J9V5B7yPpwnVNXX4VltWhFu4FurBRe
	 8VjgbWOZaa2LQFiz0p50OW7Yi8Jebn8u0qMTviZnU5vqiJj2AmQ7WGuHtROVFS8xR/KX8
	 7e5mMfyrH7BG+DGVimq9HmgxHy08YwrKEwkgwsdzkOATBH6DXacOS9Stx4kqCVFv7Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAfgux0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E79606A31A;
	Thu, 10 Dec 2026 20:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAfgux0L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796934049;
	b=oHpZi68VYlGONMUnQKPZKOn9aQT60gelZdn/L+2YMOjsBNTn+vZ5A8n/7wz/9NYtmz3Q
	 uldqRp1h8ri9IMUUr4Nd98uOJ+X6Xh9apwohVwAXhvRG8AQadtxUJokGvopy2vY9cIQDg
	 /T1RRorCAlPRVrK3VhEV36Us5mlX1QYK84sdnC/jgUwjuzkaJ7ekW0NmpLIJmROTqTkml
	 dfbH4h7azu6R8mwcOBWk1XKF9b24gfL67+DGeitfjKEfeikFR89vMO1ubQM09QPBI1bkp
	 xxEGxYUrdloAupONZZJ+0JsJHUDrK/7PHjX/axSbjHOVyGdTwGiOHqAoU/wh6vKb3Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934049;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8LDwzcoTQqDsUgGrQ1yu6R3YLjHZ7pBJtih5oWY4xJE=;
	b=nsgvV2YCFB0pMgD2wTlbt4R6bqukzaHNDUxzEEIshiwPinvCAqlTTYy1Dey5Bh0ckMws
	 zMLGgYQIjPQLSC7MdePdum2NE3gEH0BagK4ckU2ugEtvKiO4QkFeT+sENH9XwSo0bB0rS
	 qbxS6Xmya+EG2bvscNWRUuokxW1BchYGpVhsZnBbo3V+BIquWhXtzUkRKMMO0E+/bqTDr
	 mj4ARO3wyOrt+PREp2YGIksbBgsnvT6JbjuVFXNmqDMXYXqr/a+RuK9SDmh+i5s9TQ2j+
	 oXh+3TIbcc8h+VnvchelUEpwPE0eqYAzqKL3e07sNUjquIynflpuzenHeNGLZGRK4RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC1D81F00936;
	Thu, 10 Dec 2026 20:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934049;
	bh=8LDwzcoTQqDsUgGrQ1yu6R3YLjHZ7pBJtih5oWY4xJE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nAfgux0LfGrM5Ar/whb2ps4n5DEVjxTmY068wBJNquMwt+B77pg19qGRU+CazZ3lD
	 39+Wo88EeiYwgKYEZwjv4PJcvdZ/9IFgDpAk3a+r7C5XRNaQX9NKVDvWoAO2tKL5Ty
	 Se6/uL1jdcp5KLKTGy132ncviF0CM+qlZcqmofK9P0Q0rZEcGZjgkeQp3W8yutKzcL
	 eY/KyY50sSmPCiBVmCS1Ew7W5G/lks9Lxb5sCGHCxg+3tyiFU87Q1qdrFiZpbdE9WR
	 O7MOkdDyFvSveIaxJ6La3zgqfyQqJF9kV3tA+QsIR0GKbWrlfZWmoMO/2wOxGD57+y
	 qJ78RGrUXjwMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DAD852294;
	Thu, 10 Dec 2026 20:20:48 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 21:20:45 +0100
Subject: [PATCH] rust_binder: Remove two allocation lock acquisitions per
 delivery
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
Message-Id: <20261210-research-binder-delivery-allocation-v1-1-7e61f3dcdd88@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJwJG2sC/zWOyw6CQAxFf4V0bSMzEBb+inExjyI1OJh2JBjCv
 zv4WJ7m9ty7gpIwKZyqFYRmVp5SAXOoIAwuXQk5FgZb285YU6OQkpMwoOcUSTDSyDPJC904TsH
 l8o+tjdQ0xri266GYHkI9L5+W8+XL+vQ3CnlX7wnvlNCLS2HYTz/3v+tYpgjeWQMmWjJs2xt2/
 8L5uAAAAA==
X-Change-ID: 20261210-research-binder-delivery-allocation-42de3311a46f
To: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>, 
 Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796934047; l=8217;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=eyU2NAwOAk6k9zrBRHTZ4dL2mONSFAfFc7RbAR37jHA=;
 b=PD8m81dE8hgnvvbu7U7GTyRU83rhom39XXfQom/5kJ+713fnEE3HRZvk1cuPOdZHrhRKBTeqR
 IGv+AL5q5sfB96WRETbNa1fgm8cgT+hZd14XJtd2ZnaNMVoU4kpEanw
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

Transaction::do_work() takes the allocation out of the transaction to
translate file descriptors, then puts it back under the lock. After
writing the transaction metadata to userspace, it takes the allocation
out again to commit the descriptors and hand the buffer to the receiver.

Keep the allocation local across the userspace write. Put it back only
if the write fails, so the transaction still owns the buffer when it
reports the failure. This reduces the allocation lock acquisitions from
three to one for each successfully delivered request or reply.

Use the allocation's buffer address directly and remove the duplicate
data_address field from Transaction.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 drivers/android/binder/transaction.rs | 102 ++++++++++++++++------------------
 1 file changed, 47 insertions(+), 55 deletions(-)

diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
index ba26e2b246ee7c..f95b2a9c94263c 100644
--- a/drivers/android/binder/transaction.rs
+++ b/drivers/android/binder/transaction.rs
@@ -344,7 +344,6 @@ pub(crate) struct Transaction {
     pub(crate) flags: TransactionFlags,
     data_size: usize,
     offsets_size: usize,
-    data_address: usize,
     sender_euid: Kuid,
     txn_security_ctx_off: Option<usize>,
     start_time: Instant<Monotonic>,
@@ -384,7 +383,6 @@ pub(crate) fn new(
         }
         let target_node = node_ref.node.clone();
         alloc.set_info_target_node(node_ref);
-        let data_address = alloc.ptr;
 
         Ok(DTRWrap::arc_pin_init(pin_init!(Transaction {
             debug_id: info.debug_id,
@@ -397,7 +395,6 @@ pub(crate) fn new(
             flags: info.flags,
             data_size: info.data_size,
             offsets_size: info.offsets_size,
-            data_address,
             allocation <- kernel::new_spinlock!(Some(alloc.success()), "Transaction::new"),
             is_outstanding: Atomic::new(false),
             txn_security_ctx_off,
@@ -427,7 +424,6 @@ pub(crate) fn new_reply(
             flags: info.flags,
             data_size: info.data_size,
             offsets_size: info.offsets_size,
-            data_address: alloc.ptr,
             allocation <- kernel::new_spinlock!(Some(alloc.success()), "Transaction::new"),
             is_outstanding: Atomic::new(false),
             txn_security_ctx_off: None,
@@ -626,53 +622,13 @@ pub(crate) fn can_replace(&self, old: &Transaction) -> bool {
         self.code == old.code && self.flags == old.flags && target_node_match
     }
 
-    fn prepare_file_list(&self) -> Result<TranslatedFds> {
+    fn take_allocation(&self) -> Result<(Allocation, TranslatedFds)> {
         let mut alloc = self.allocation.lock().take().ok_or(ESRCH)?;
-
-        match alloc.translate_fds() {
-            Ok(translated) => {
-                *self.allocation.lock() = Some(alloc);
-                Ok(translated)
-            }
-            Err(err) => {
-                // Free the allocation eagerly.
-                drop(alloc);
-                Err(err)
-            }
-        }
+        let files = alloc.translate_fds()?;
+        Ok((alloc, files))
     }
-}
-
-impl DeliverToRead for Transaction {
-    fn do_work(
-        self: DArc<Self>,
-        thread: &Thread,
-        writer: &mut BinderReturnWriter<'_>,
-    ) -> Result<bool> {
-        let send_failed_reply = ScopeGuard::new(|| {
-            if self.target_node.is_some() && !self.flags.is_oneway() {
-                let reply = Err(BR_FAILED_REPLY);
-                self.from.deliver_reply(reply, &self, None);
-            }
-            self.drop_outstanding_txn();
-        });
-
-        let files = if let Ok(list) = self.prepare_file_list() {
-            list
-        } else {
-            // On failure to process the list, we send a reply back to the sender and ignore the
-            // transaction on the recipient.
-            binder_debug!(
-                FailedTransaction,
-                "transaction {} to {} failed, fd fixups failed, size {}-{}",
-                self.debug_id,
-                self.to.task.pid(),
-                self.data_size,
-                self.offsets_size
-            );
-            return Ok(true);
-        };
 
+    fn write_to_user(&self, writer: &mut BinderReturnWriter<'_>, data_address: usize) -> Result {
         let mut tr_sec = BinderTransactionDataSecctx::default();
         let tr = tr_sec.tr_data();
         if let Some(target_node) = &self.target_node {
@@ -683,11 +639,11 @@ fn do_work(
         tr.code = self.code;
         tr.flags = u32::from(self.flags);
         tr.data_size = self.data_size as uapi::binder_size_t;
-        tr.data.ptr.buffer = self.data_address as uapi::binder_uintptr_t;
+        tr.data.ptr.buffer = data_address as uapi::binder_uintptr_t;
         tr.offsets_size = self.offsets_size as uapi::binder_size_t;
         if tr.offsets_size > 0 {
             tr.data.ptr.offsets =
-                (self.data_address + ptr_align(self.data_size).unwrap()) as uapi::binder_uintptr_t;
+                (data_address + ptr_align(self.data_size).unwrap()) as uapi::binder_uintptr_t;
         }
         tr.sender_euid = self.sender_euid.into_uid_in_current_ns();
         tr.sender_pid = 0;
@@ -706,13 +662,49 @@ fn do_work(
         // Write the transaction code and data to the user buffer.
         writer.write_code(code)?;
         if let Some(off) = self.txn_security_ctx_off {
-            tr_sec.secctx = (self.data_address + off) as u64;
-            writer.write_payload(&tr_sec)?;
+            tr_sec.secctx = (data_address + off) as u64;
+            writer.write_payload(&tr_sec)
         } else {
-            writer.write_payload(&*tr)?;
+            writer.write_payload(&*tr)
         }
+    }
+}
 
-        let mut alloc = self.allocation.lock().take().ok_or(ESRCH)?;
+impl DeliverToRead for Transaction {
+    fn do_work(
+        self: DArc<Self>,
+        thread: &Thread,
+        writer: &mut BinderReturnWriter<'_>,
+    ) -> Result<bool> {
+        let send_failed_reply = ScopeGuard::new(|| {
+            if self.target_node.is_some() && !self.flags.is_oneway() {
+                let reply = Err(BR_FAILED_REPLY);
+                self.from.deliver_reply(reply, &self, None);
+            }
+            self.drop_outstanding_txn();
+        });
+
+        let (mut alloc, files) = if let Ok(prepared) = self.take_allocation() {
+            prepared
+        } else {
+            // On failure to process the list, we send a reply back to the sender and ignore the
+            // transaction on the recipient.
+            binder_debug!(
+                FailedTransaction,
+                "transaction {} to {} failed, fd fixups failed, size {}-{}",
+                self.debug_id,
+                self.to.task.pid(),
+                self.data_size,
+                self.offsets_size
+            );
+            return Ok(true);
+        };
+
+        if let Err(err) = self.write_to_user(writer, alloc.ptr) {
+            // A failed userspace write leaves the transaction responsible for the allocation.
+            *self.allocation.lock() = Some(alloc);
+            return Err(err);
+        }
 
         // Dismiss the completion of transaction with a failure. No failure paths are allowed from
         // here on out.
@@ -731,7 +723,7 @@ fn do_work(
 
         // When this is not a reply and not a oneway transaction, update `current_transaction`. If
         // it's a reply, `current_transaction` has already been updated appropriately.
-        if self.target_node.is_some() && tr_sec.transaction_data.flags & TF_ONE_WAY == 0 {
+        if self.target_node.is_some() && !self.flags.is_oneway() {
             thread.set_current_transaction(self);
         }
 

---
base-commit: d8a224506c16f8b1f3ccb01c8608d94a7fb65da1
change-id: 20261210-research-binder-delivery-allocation-42de3311a46f

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


