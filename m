Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946449;
	b=1hzv6fNGwRPitHyDEGpT17wISFpCYlQZfwXDLd2P98dsGEG3v1PalANu0W0HWaHoyedj
	 mQYiSQy645BqwjQIPnRH6J+Aor8PSk43Mm6ZqWmWsba02Yz/nxb2nm1YkWdBFOFuwjKKx
	 aIeHg1GUzqsxwGhFt3lmHdPDyV/Jwn1uopvfmWi0VvWEFLJjRU+tcqTQMrR6sQWMuT3EY
	 5nYK+xN7vs5fq5I+GpM+sbK17Bit3rPWDIlMdEPP0gLmlqm8XCcMiSjJLSOrRl1tPLaZv
	 w8iigB2eKT15wv6y2yS4/GS3tV5WlfOjZgtuuhRyPaYu7qOmRO56ljVPAm5uOB9moHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CgXETsoakHVmFmQpJA1DkqXuGyh/sUMkqOJrbR4+fr4=;
	b=y9ar3it69kOSUdVvL8JKRFtil1MyP9H9odrs5Lw4lIjN5oAjZb53GBveNbmkndS+hvnJ
	 Llb+/Pb2NjtYjvP+szaGpbjC6oRkwDM4nA2VZj7fUqRo0e1Kgepcf+KqxEr1HmNLsz3bs
	 /ge0xaa0mcAwxILTi7dhlQNA4WjuU+rTBQxQ7eII+5O1GWkej/KExBZog0GSq9Tr1IP16
	 g2hk2lp1oHq9THYlA0U33vcGEd2UUFG+eyydsFiALnah6IUyNi9TcHcQyGYEmOqob/tRX
	 W8W9T18Xb2IB/91AaM3Hx3JjnrB1WbjJIkwHPrrx3q24BQvJdJxj6qJrfTNn3OBANBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=if2qYyNK;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFC3606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 10:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFC3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=if2qYyNK
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-386c336eab8so6264786eec.0
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 02:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946448; x=1796551248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgXETsoakHVmFmQpJA1DkqXuGyh/sUMkqOJrbR4+fr4=;
        b=if2qYyNKsYVpRy3MdrP2Aq7rEjO92sUs4JXeANNiWQ7msxgurKJmeFGEbAE756z9Fh
         qfWjjAKbNISgQSiMLBlpthRBQmTpo8OLXcRil9/MWIRwu9NZYCECpAprDt6f7TBWt9Dw
         5d9ol4o0UZmN/xkKbn15N+qCOT95HHrDwQQJFJ5f0r9SFtlOdLRQw4tf6CpVE/Svttb5
         OZVedW7kX9pUYDzeI+W6prFQDRzH43JO7IO9UGSNYWvTXMr+bvTyRUUiKHbWfCfXd22k
         vfxuM1oAzrNe9Z157EqB6aP/s5N1AB02m7Ma2itYdhkn+oV9mFe3jvnqrkt6CKcyXhF4
         mR9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946448; x=1796551248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgXETsoakHVmFmQpJA1DkqXuGyh/sUMkqOJrbR4+fr4=;
        b=ljSKxs0uQ07kcvzZ60/qY1h3C7BLdkJ8WR0eN0CvNcOVybfQZuItsHwMImKve2XHjW
         5POMdpOx4BXizSLeE5eBNzb1SIa3ePDVlY2Iou+7sRJs+sr2bPWFrT8N9ScQWRbU2baR
         WAMQbM8T8FKAOHblltcFOt8LcSOLYXf1Hy8nSbzHWabeodV6PtLMMv6wGx5kkX3O4Ikf
         YHGFWlXIPgzxs5ICXajQgpyZlxZqxPTkj4RlXwZeaAhO05WK6vzqlsHj3MkWXpwbqZ4u
         4vRofusZk7Vlc0U2XB6TQdaOKgxymWtCJyQRr5M5Qj1WYBW1yhYVrHh5K1KEJBYVFAKv
         JboQ==
X-Forwarded-Encrypted: i=1; AL+hErFxDS8PrUkEHpChbRioQXhVuFhkH2nI+jxVvfE2o3MVZS3RMA5XMDPOo3cS9DmmzufCoeZscBlRttNorLvLiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8EkytYUTV7diMJ8YggKA8dW4a1BlvvM3XPcY8K/eYq+Ngk5Sg0
	I4z7g4bvVlsGKlIU6aA+8TisrL4oyjKn/7Kc/Tr0GefVp5YbaErLnejr
X-Gm-Gg: AZFdTZeKjm+m+heSlhgN0At3JNhGJbokr5tv/tnfnI+z0xrAkuyTDsoOgPjQfpiJMdp
	I09HAUhdGnfIg7288s4ny22SZV/guZnA5iDYd3R9rpj5z+DIY+XXVYhP8A2E+mVI+8vKfpDvkXY
	dTshlXk9Isn307NRYqQw96YWkXVAOAcUwbsPCZuanEUMv1egvB38lI1D58gW9LEZBIiXYjyh/0v
	FxEz+Z0N6PIghB3l8xZsLV1X1RKM8u4sItLrV/DAqhhyG9KiufD8RUgwv2M4Y7oUa+H3ZESd6G9
	RdbhQMmzOE26sduTU7SwLpdTJ+ydV7Xe7dj37JjEronafjddEzDFVas3Kh6A2p9QTjrs6z47MGw
	Llz+gPIiMJr/dj387CJbrd58LW0tqXvcdOqJ6wARLWzisXvzV4HpuZv+tMwuwh7cMM7VGZgr9c4
	YguU46yRkT8oxyRkgKa5Ft2d65JFhRPUustH0Cp4jPsrBPc1NQ2mK6kKCKUWKATrRyxHb/mR9LF
	tpFWsSF9t67cyGUM8yFY1yeBuAp8RWAmF8peMPLE+CxMbNqD/ZB8Q/VikhY2KhaqTVm2rcnjRDF
	ZqCM6AVPgRsYMtoAkqmKkYEiuyOwBLgFYeE/oD8=
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr33494792eec.6.1795946447566;
        Sun, 29 Nov 2026 02:00:47 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm81500375eec.20.2026.11.29.02.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:00:47 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v4] rust_binder: rollback freeze listener state on BR_FROZEN_BINDER write failure
Date: Sun, 29 Nov 2026 15:30:20 +0530
Message-ID: <20261129100020.11665-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128175608.27768-1-adhyanshverma2010@gmail.com>
References: <20261128175608.27768-1-adhyanshverma2010@gmail.com>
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

In FreezeMessage::do_work(), when delivering a BR_FROZEN_BINDER
notification to userspace, freeze.is_pending is set to true and
freeze.last_is_frozen is updated to Some(is_frozen) before dropping
node_refs and writing the command and payload to userspace via writer.

If writing BR_FROZEN_BINDER or BinderFrozenStateInfo fails (e.g. if
userspace provided an invalid or unmapped buffer), the error is
propagated to the caller. However, is_pending was left set to true and
last_is_frozen was left updated.

Because userspace never received BR_FROZEN_BINDER, it will never send
BC_FREEZE_NOTIFICATION_DONE (which is the command that clears
is_pending). As a consequence, is_pending remains permanently true,
causing all future freeze state notifications for this listener to be
silently dropped in do_work(). Furthermore, clearing the listener via
BC_CLEAR_FREEZE_NOTIFICATION also requires !listener.is_pending to send
the clear completion message, permanently wedging the listener.

Fix this by handling write errors in FreezeMessage::do_work():
- Track listener modifications with a generation counter to detect
  concurrent clear, notification done, or duplicate registrations while
  node_refs is dropped across userspace writes.
- Maintain a monotonic freeze_listener_epoch counter on ProcessNodeRefs
  to assign distinct initial generation values to newly inserted
  listeners, preventing ABA races with stale rollbacks on re-created
  listeners using the same cookie.
- If the listener generation is unchanged, reset freeze.is_pending to
  false and roll back freeze.last_is_frozen to its previous value.
- If a duplicate registration concurrently observed is_pending == true
  and incremented num_pending_duplicates, decrement it and increment
  num_cleared_duplicates so the cleared duplicate can be completed
  without expecting a phantom BC_FREEZE_NOTIFICATION_DONE.
- Re-queue the FreezeMessage work item to thread.process.push_work() so
  that notifications or pending clears can be retried on the next read.
- Propagate the error back to the caller.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
v3 -> v4:
- Bump listener generation in freeze_notif_done() when clearing is_pending
  to prevent stale do_work() rollback from corrupting subsequent notifications
- Add monotonic freeze_listener_epoch to ProcessNodeRefs to initialize newly
  inserted listeners with distinct generation values, avoiding ABA races
  when a listener is re-created with the same cookie
v2 -> v3:
- Add generation counter to FreezeListener to avoid corrupting concurrent
  duplicate registrations; adjust num_pending_duplicates on write failure
v1 -> v2:
- Re-queue failed FreezeMessage to process work queue via push_work()
- Avoid race with concurrent BC_CLEAR_FREEZE_NOTIFICATION: only revert
  last_is_frozen if !freeze.is_clearing, while resetting is_pending to
  false so that requeued do_work() can deliver pending clear completion
 drivers/android/binder/freeze.rs  | 54 ++++++++++++++++++++++++++++---
 drivers/android/binder/process.rs |  7 ++++
 2 files changed, 56 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d81..9a79aaba9a6 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -41,6 +41,9 @@ pub(crate) struct FreezeListener {
     num_pending_duplicates: u64,
     /// Number of cleared duplicates that can be deleted.
     num_cleared_duplicates: u64,
+    /// Generation counter incremented on clear or duplicate registration to detect concurrent
+    /// modifications while node_refs is dropped during userspace write.
+    generation: u64,
 }
 
 impl FreezeListener {
@@ -128,12 +131,45 @@ fn do_work(
             let mut state_info = BinderFrozenStateInfo::default();
             state_info.is_frozen = u32::from(is_frozen);
             state_info.cookie = freeze.cookie.0;
+            let prev_is_frozen = freeze.last_is_frozen;
+            let generation = freeze.generation;
             freeze.is_pending = true;
             freeze.last_is_frozen = Some(is_frozen);
             drop(node_refs);
 
-            writer.write_code(BR_FROZEN_BINDER)?;
-            writer.write_payload(&state_info)?;
+            let res = writer
+                .write_code(BR_FROZEN_BINDER)
+                .and_then(|()| writer.write_payload(&state_info));
+            if let Err(err) = res {
+                let should_requeue = {
+                    let mut node_refs = thread.process.node_refs.lock();
+                    if let Some(mut freeze_entry) =
+                        node_refs.freeze_listeners.find_mut(&self.cookie)
+                    {
+                        let freeze = freeze_entry.get_mut();
+                        if freeze.generation == generation {
+                            freeze.is_pending = false;
+                            freeze.last_is_frozen = prev_is_frozen;
+                        } else {
+                            if freeze.num_pending_duplicates > 0 {
+                                freeze.num_pending_duplicates -= 1;
+                                freeze.num_cleared_duplicates += 1;
+                            } else {
+                                freeze.is_pending = false;
+                            }
+                        }
+                        true
+                    } else {
+                        false
+                    }
+                };
+                if should_requeue {
+                    if let Some(msg) = Arc::into_unique_or_drop(self).map(ListArc::from) {
+                        let _ = thread.process.push_work(msg);
+                    }
+                }
+                return Err(err);
+            }
             // BR_FROZEN_BINDER notifications can cause transactions
             Ok(false)
         }
@@ -187,7 +223,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
         let mut info;
         let mut freeze_entry;
         let mut node_refs_guard = self.node_refs.lock();
-        loop {
+        let initial_generation = loop {
             let node_refs = &mut *node_refs_guard;
             info = match node_refs.by_handle.get_mut(&handle) {
                 Some(info) => info,
@@ -204,6 +240,10 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                 return Err(EINVAL);
             }
             let node_ref = info.node_ref();
+            if matches!(node_refs.freeze_listeners.entry(cookie), rbtree::Entry::Vacant(_)) {
+                node_refs.freeze_listener_epoch = node_refs.freeze_listener_epoch.wrapping_add(1);
+            }
+            let initial_generation = node_refs.freeze_listener_epoch;
             freeze_entry = node_refs.freeze_listeners.entry(cookie);
 
             if let rbtree::Entry::Occupied(ref dupe) = freeze_entry {
@@ -223,14 +263,14 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                 .node
                 .add_freeze_listener(self, &mut afl_vec_alloc)?
             {
-                Ok(()) => break,
+                Ok(()) => break initial_generation,
                 Err(resize_target) => {
                     drop(node_refs_guard);
                     afl_vec_alloc = KVVec::with_capacity(resize_target, GFP_KERNEL)?;
                     node_refs_guard = self.node_refs.lock();
                 }
             }
-        }
+        };
 
         match freeze_entry {
             rbtree::Entry::Vacant(entry) => {
@@ -243,6 +283,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                         is_clearing: false,
                         num_pending_duplicates: 0,
                         num_cleared_duplicates: 0,
+                        generation: initial_generation,
                     },
                     alloc,
                 );
@@ -257,6 +298,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                 dupe.last_is_frozen = None;
                 dupe.is_pending = false;
                 dupe.is_clearing = false;
+                dupe.generation = dupe.generation.wrapping_add(1);
             }
         }
 
@@ -300,6 +342,7 @@ pub(crate) fn freeze_notif_done(self: &Arc<Self>, reader: &mut UserSliceReader)
                 clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
             }
             freeze.is_pending = false;
+            freeze.generation = freeze.generation.wrapping_add(1);
         }
         drop(node_refs_guard);
         if let Some(clear_msg) = clear_msg {
@@ -346,6 +389,7 @@ pub(crate) fn clear_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReader)
             return Err(EINVAL);
         };
         listener.is_clearing = true;
+        listener.generation = listener.generation.wrapping_add(1);
         _to_free_fl = listener.node.remove_freeze_listener(self);
         *info.freeze() = None;
         let mut msg = None;
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..e46bbb74ed7 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -417,6 +417,12 @@ struct ProcessNodeRefs {
     /// There might be multiple freeze listeners for the same node, but at most one of them is
     /// active.
     freeze_listeners: RBTree<FreezeCookie, FreezeListener>,
+    /// Monotonically increasing counter bumped each time a new FreezeListener is inserted via
+    /// Entry::Vacant. Used as the initial `generation` value to avoid ABA races where a new
+    /// listener is inserted with the same cookie and a generation of 0 after the original
+    /// listener was removed, which would cause stale rollback code in FreezeMessage::do_work()
+    /// to incorrectly match and corrupt the new listener's state.
+    freeze_listener_epoch: u64,
 }
 
 impl ProcessNodeRefs {
@@ -426,6 +432,7 @@ fn new() -> Self {
             handle_is_present: IdPool::new(),
             by_node: RBTree::new(),
             freeze_listeners: RBTree::new(),
+            freeze_listener_epoch: 0,
         }
     }
 }
-- 
2.56.1

