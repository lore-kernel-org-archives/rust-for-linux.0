Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795978155;
	b=HAAy2zp3EVvJTv3XkFEeSddvMvcEtBLjGgWtZCyRgwQplbvEO0/4uw6leexk5C+QvGx8
	 NCctMydQH9dEK+kIcSXuuvMeNHKA+zu+NSJGEuaOesnCois6fap/YJOA9q75lzAXFvzmn
	 hdPpb/iF3H4iBa9piNHCz2JiK7dmar5VHXS6BlYDnC/Ofv3JSnph8E7rUjAaozW9sYJxM
	 biuZtChocKuq3YdSKdxUA+dvYL/m/Bpjrjg6w/GtZf9Hw+quc6d6Eqc6T2BPungQg2eMp
	 8eDLOBYgczr6ymw7jX7KuTKujCufjUX0TfzMa8YL7+5uWL99Rf8ttFVdKnoyO2cS3qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978155;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDFHnJc3ebTgY68XGO3//Fz6WVAaFS56FrW1nwVQa84=;
	b=2Jhh4eraFbJd02JsDW+l/BgdMzDHDLQ7BBp9w8d0TSmrGtIc0MQuT1TgO0kmYqP6OY1d
	 u2B6sI5SlXoVpc6yrY5uqmIclcCSPpqWNzYFtdtz57squYa+69uJFjOz8v3XLX8ejaQ2E
	 THt9jDEoMeUhJAuOSsODFfHgflUPAyoKnF7t9322U5e/vTUsRW7PaKm+G7NrR9VazJkpj
	 UycHHHILTBEbcvkpb3UNVICSZJntISoS8Z1Emg1Re6LpiSzYWuZO9PDYKcjcPlhWPQTIA
	 qbjhpmQjtcs6YwWPF7Z1ZyvDWd2+7ASB1hD3/CkDgv5rCRPghPaGYyKCb+/e4/UxCEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp0W606i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B34606A323;
	Sun, 29 Nov 2026 18:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp0W606i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795978155;
	b=bX4xZkKQ7HJlRJ0oeKp0uKZPrPJZvb5TpBGj2pEhdc2D664nOVBlnHlHcrhp5ufSakJs
	 ZHtqw7MwJvugWEwx0QRq06hRmCcAeuwFEhHu1UHe2heRd7neSdm78wmqbuHJxKOBMroU/
	 nmkvOsSqqOKSjOGDF/tza+0LPn3yE8cWBPT7yZbeiZ5QhXAJocZHHAunfFE/AWRiB/IMH
	 rGkttL/cJyiDiWLG0e2wiYLQR3H3R8OXPNlSXl5eMDY+yTtzCDbVfNgUJTBG8J5fBmlHx
	 6LP86lX9EM3xvBY88gcYmuwae+q+Wwfe1J4X12MbwlnXLR2ivzU92EdFaBBpndHiThA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795978155;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDFHnJc3ebTgY68XGO3//Fz6WVAaFS56FrW1nwVQa84=;
	b=rItne8V649K1KIVlmEAv8jERp6pEcCMItxOv8UaVUCIqmz2+mIqAY8ryqaxYnoiSXkEB
	 5QT85IGyiTYSwRxk6P0xUQNB3QftjGK4Q1wU2bz22MD2wejhZKbFFcQbR8nUQCr6bZYVm
	 Fj8BYBQ3Xj/2aWbpds0Pl9rbop3IZu1FWMvNESXk2tNGEBHLQdLPTSeyZiyPbULo7O8f1
	 615zF6zVC2XTmSEJK9EsXv+NFmNWn7suUnbYqC2RyWi5/zaOBxHEmAThGdTO13vOvn7yz
	 OV2LQYOHFaSFAklX3ToTQ8/GmG5a0+qTj3xgXEIlBW6qjNaTSysn137ubbFaAnDFKaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0CFB1F00896;
	Sun, 29 Nov 2026 18:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978155;
	bh=LDFHnJc3ebTgY68XGO3//Fz6WVAaFS56FrW1nwVQa84=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mp0W606iHO4siAu+uAL54G/oLc4bbHIquyVX7cxWSk5D49Y51hBthCkVRlptc9+Q6
	 p4Y1lznCSd7TCAU9Scxgx5mG+V2XspjoZ4u8eQ91v0Ub2aOhHEKW+oAE+ZXPnpTG7d
	 DoOdLLY0N6/kbZC/GEvvSkJtbfuG52m8UpcGiZUH31PJYvN4ydHa+K9DCCnU3rSA4B
	 DaZnQ2qY4R621gx+jnK4uAef2CgmiOTnQ/Ss3AUmp7ar5nkC97CBsJJNzXt38Ig1R4
	 reXwSVKrkuFlr16Tw3ciOj9+Jt0lghtEvNKVtvzte2fJechzMhSRUGIEeDbUa6ayrC
	 52etZiDtzhzuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 703654E55D;
	Sun, 29 Nov 2026 18:49:10 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 19:49:07 +0100
Subject: [PATCH v2] rust_binder: Reuse the free-index node in the range
 allocator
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
Message-Id: <20261129-perf-binder-range-allocator-v2-1-dfb801051c61@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKJzDGsC/42Oyw6CMBBFf4V07agtb1f+h2FR2gHGQCEtEgzh3
 21xbeLyzNw5czfm0BI6dos2ZnEhR6PxIE4RU500LQJpz0xcRca5yGBC20BNRqMFewRk349KzqO
 FpojjUstcJzpj3jBZbGg97I/qy+5VP1HNQRkStXQItfeoLowCXn7IfR0LAzkFBtc5HHfk/OJ9d
 F94ePJfzYUDh1yXIkmLVOdxem8HSf1ZjQOr9n3/AM4LkV0VAQAA
X-Change-ID: 20261126-perf-binder-range-allocator-f8339da7d4d6
To: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>, 
 Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795978150; l=5881;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=w45B9cQw4zLnqSvbmHnxQROkJ2Hx4cbmCsSh3Z7Q+ZU=;
 b=mFMNF2ud2e5AU76HhZdToEyb8zFw+B4ghenveYSoBYzv6Ji8PtavSpC6UPuwrZK3pkU+gZwLs
 dXSNWkkWOlVCOZng++ervhe3H9m4nxYUpqzFF4K8j/5KLRv5OJsXc7o
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

A tree reservation prepares a spare free-index node so releasing the
buffer can reinsert the free range without allocating under the
process spinlock. When the allocator selects a range, it removes and
frees that range's existing free-index node.

Keep a mutable cursor at the selected free-index node and remove the
node through that cursor after finding the corresponding descriptor.
This avoids searching the free tree again to remove the same node.

Convert the detached node into an RBTreeNodeReservation and store it
with the buffer. The release path can initialize the key after
coalescing the range. This reduces preparation from three fresh node
allocations to two and avoids one free under the process spinlock
per successful tree reservation, for both exact fits and splits.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
Changes in v2:
- Run rustfmt on drivers/android/binder/range_alloc/tree.rs.
- Remove the selected free-index node through the mutable cursor (Alice).

v1: https://lore.kernel.org/rust-for-linux/20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com/

OpenAI Codex assisted with coding and testing.
---
 drivers/android/binder/range_alloc/tree.rs | 60 ++++++++++++------------------
 1 file changed, 24 insertions(+), 36 deletions(-)

diff --git a/drivers/android/binder/range_alloc/tree.rs b/drivers/android/binder/range_alloc/tree.rs
index f0cd46f223d56..ad2b42811a560 100644
--- a/drivers/android/binder/range_alloc/tree.rs
+++ b/drivers/android/binder/range_alloc/tree.rs
@@ -139,12 +139,6 @@ pub(crate) fn debug_print(&self, m: &SeqFile) -> Result {
         Ok(())
     }
 
-    fn find_best_match(&mut self, size: usize) -> Option<&mut Descriptor<T>> {
-        let free_cursor = self.free_tree.cursor_lower_bound(&(size, 0))?;
-        let ((_, offset), ()) = free_cursor.current();
-        self.tree.get_mut(offset)
-    }
-
     /// Try to reserve a new buffer, using the provided allocation if necessary.
     pub(crate) fn reserve_new(
         &mut self,
@@ -164,32 +158,34 @@ pub(crate) fn reserve_new(
             self.free_oneway_space
         };
 
-        let (found_size, found_off, tree_node, free_tree_node) = match self.find_best_match(size) {
-            None => {
+        let (cursor, desc) = self
+            .free_tree
+            .cursor_lower_bound_mut(&(size, 0))
+            .and_then(|cursor| {
+                let ((_, offset), ()) = cursor.current();
+                let desc = self.tree.get_mut(offset)?;
+                Some((cursor, desc))
+            })
+            .ok_or_else(|| {
                 pr_warn_ratelimited!("ENOSPC from range_alloc.reserve_new - size: {}\n", size);
-                return Err(ENOSPC);
-            }
-            Some(desc) => {
-                let found_size = desc.size;
-                let found_offset = desc.offset;
+                ENOSPC
+            })?;
+        let found_size = desc.size;
+        let found_off = desc.offset;
 
-                // In case we need to break up the descriptor
-                let new_desc = Descriptor::new(found_offset + size, found_size - size);
-                let (tree_node, free_tree_node, desc_node_res) = alloc.initialize(new_desc);
-
-                desc.state = Some((
-                    DescriptorState::new(is_oneway, debug_id, pid),
-                    desc_node_res,
-                ));
-                desc.size = size;
-
-                (found_size, found_offset, tree_node, free_tree_node)
-            }
-        };
+        // Keep the removed index node so releasing this buffer can restore a free range
+        // without allocating under the lock.
+        let free_node_res = cursor.remove_current().1.into_reservation();
+        desc.state = Some((
+            DescriptorState::new(is_oneway, debug_id, pid),
+            free_node_res,
+        ));
+        desc.size = size;
         self.free_oneway_space = new_oneway_space;
-        self.free_tree.remove(&(found_size, found_off));
 
         if found_size != size {
+            let remainder = Descriptor::new(found_off + size, found_size - size);
+            let (tree_node, free_tree_node) = alloc.initialize(remainder);
             self.tree.insert(tree_node);
             self.free_tree.insert(free_tree_node);
         }
@@ -430,35 +426,27 @@ fn try_change_state<F, Data>(&mut self, f: F) -> Result<Data>
 pub(crate) struct ReserveNewTreeAlloc<T> {
     tree_node_res: RBTreeNodeReservation<usize, Descriptor<T>>,
     free_tree_node_res: FreeNodeRes,
-    desc_node_res: FreeNodeRes,
 }
 
 impl<T> ReserveNewTreeAlloc<T> {
     pub(crate) fn try_new() -> Result<Self> {
         let tree_node_res = RBTreeNodeReservation::new(GFP_KERNEL)?;
         let free_tree_node_res = RBTreeNodeReservation::new(GFP_KERNEL)?;
-        let desc_node_res = RBTreeNodeReservation::new(GFP_KERNEL)?;
         Ok(Self {
             tree_node_res,
             free_tree_node_res,
-            desc_node_res,
         })
     }
 
     fn initialize(
         self,
         desc: Descriptor<T>,
-    ) -> (
-        RBTreeNode<usize, Descriptor<T>>,
-        RBTreeNode<FreeKey, ()>,
-        FreeNodeRes,
-    ) {
+    ) -> (RBTreeNode<usize, Descriptor<T>>, RBTreeNode<FreeKey, ()>) {
         let size = desc.size;
         let offset = desc.offset;
         (
             self.tree_node_res.into_node(offset, desc),
             self.free_tree_node_res.into_node((size, offset), ()),
-            self.desc_node_res,
         )
     }
 }

---
base-commit: 917fcbf033154a6c8d83cfa6c88f012b71eb37b2
change-id: 20261126-perf-binder-range-allocator-f8339da7d4d6

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


