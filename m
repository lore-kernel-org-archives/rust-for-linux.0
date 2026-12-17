Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493996;
	b=Qeuml1gjLu+yIwr/r5QtIwD+PYXNM9iWmSQ3L+wEhrtVrm6s/Shauiq52OVWRmAG/buL
	 kl8oQ3YsoLR3ou6koP0sP+/aMhijKGBLbBqcna6ZQmH5DtGtuRWoBf5xgqd563vr3y+Sz
	 38Nn/HDNuZik+izvDConGeHNyt4VgoQbXX4izRTEQ2dJKwA7O+bjUEF+qmR+EcEYV2IX8
	 CVkIixWFdaVhRRvDIbM60y9npZg9hZwFVXDs8XwhHcphizM0KgNj5tK2lAdkuepctdBcV
	 3z0AHTaYh5WiA22vX3vxA/PqbCK6mrvcTs5ef+WvH88fER0xQC5ZYDartGGV3LsxDug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
	b=xZaSUl826kwRYc5MMLqmFkOadudTWLMLB56OcBArI7Bo5+HZif8eiFawMdahwsahQzSj
	 cAK8da7uQkkx/fgo3t4DgMQxUoPx0LYWcrHkeHj9UFoW7qksp1zi7YWAzRGoraqF+IVUg
	 wTbj4ZXOlFq754s85TFdSDGAmTVUl9I1Y42NlHVroKSqeWcIW2Vdu/P1i0ywk+A7Rhrki
	 1Mh63q3LG3PuH+4f82+74MQbawYXpWPz/qGmJABQ+xgIJHhx/vqZCJLiSFG8DKBjtjXOO
	 emqewp2sfnTFvVO6+OKhU7/OXzrEQPJlcGfN0XxjNqcWlIsyNEIIkh4yWok+/UwQQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=creC4Q1Z;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D202606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D202606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=creC4Q1Z
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so194784b3a.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493995; x=1798098795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
        b=creC4Q1Z381+Oko6XazORnB/dzSm1xGptAOIMsSXiS7KOhkINYt+wdkPSJwOwcrmge
         X4YCTyATlOxeUYeF7qh7KQ4AzUBajRmZ9kDv3VY1QUrdeGwP6UQPtiRSQpFXnycmwTsh
         Ck3FXbsGiyBRZmn9RHOUeiC0qVNL8UKLN/ON0escFbgxlOjczJant6oxP5mexIwLHBNp
         sYoQFm03Dn1knYAxMyFZsvtuEjUhoTniclnC36bN1PEPcNc9Dzp5Mfxp0c0HVrh8KM0H
         XDKk/ema6eWNOYcF9fCCCbXnfHQVZfiLl8at03dd6KGJmJl/2+wstKzNgWwe+4EQF6az
         EcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493995; x=1798098795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
        b=G0wjd0NYKyZgUOZ0aKeiZ+5m90FHWECxB0fYTdF7UR97+IkmlBv0GHltspkmjUdyGA
         FwVZxiBSds6B1Xi208T6I9mijKpIWn27OU+EAovUv5EeDlil+lFpIC3g/pHMsGNJCnpR
         wNY5Lecx7U2hulRMLUGWtLoSF4+YmbK91VQF3wmNdvbPgC6HrDndqDCVa7MCZZJ+acZo
         QGvhmazKeQ8W+a9YCQqaiHLiSkNEe5I2yX4wHMiQ714SUwdyWV6oPmf20+303e1aJDBl
         0sTo32s2Zyzvjmio04W1LiYrxE12BEtV0vEcu446gOP3icu6AfT28XkBHKwlsCIJ5zTS
         k5jw==
X-Forwarded-Encrypted: i=1; AL+hErGhNVu+SsN+R0nW7+pO3WiW1SXYImFGa+alPp7b557vthCqWAe6jSWCWQ0ltOkDYbDjQsHus5Z8aRokqfPV1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkOR0+ONlI0erInXz9oNhdNWEaPzAg7/ITLDxNhEh8zeqoyEk/
	2Cc7i0RpqHV5l3yTaa3SiXpllAtKlzxuK50fCWIvVqJgRFuoW3PJVzn2
X-Gm-Gg: AZFdTZe/6P45ERPrQYJxaZOuPHZVmSYIVzaOKQU0QwQ/EDDa3gnRUr3a1iAzFY/+j+v
	NvTDjjVikiwiUCI31bahYrCWFYYvvHEpjL1ntKUa8WuE292H2iWBUmgnQO6POKAbFCatekjwPun
	nmSNJU+5DfevkTpbPphjaltqk59EZeZccUItm35KcmzhctMxrHEhshzMwsUZauhVGd7+vz2fMnP
	gddMw+G/eL9eOrgYVtA625MWCONZ9oFczPuM9+CirN8bcGGBvvW4TuRoP7MjZp9OqH7as8DCB62
	OzwrhAkP55iG1L/Dw5l3Xi8DJOgAl+Sc96/SXbH4z1UvkZ77yyUCxlACeOUSuiqUj+MoN6I9giK
	mn9g472M2a3YjUzv3e9AznmWwN6DeUSh1KGy5irmhvgJSi7T3Vhw2mLl2TvUz/oIJYHCcaddjs6
	Ck5CUs+JfT9gA/04KV9Hfl4LiXEElxj8kGEGOVJcxh/G5kZA/9bVcMeoDfXpo7XWPn7m+Qrg2pD
	YlwIkbXtAwAt3uM0El6uACoGuZk/HgiXaO3Y9oVhL6qIUv7svmcf3h2bFIiIFy4hZD/wLJ0H5TI
	rmzE3UFnDa/89Y1srnOjuNQtoQtylvmXkVtgJLQ+AJCWl3V2aRAzLpYxfI+ihCSbIDdk+b2ws8i
	loL8wpazyc6t+OLrSpz38Ol6mVdAx7+ad4sMG2oJRpuu/gMI=
X-Received: by 2002:a05:6a00:28cd:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f210f22938mr693563b3a.47.1797493994563;
        Wed, 16 Dec 2026 23:53:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:53:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/tyr: retain slot data when activation fails
Date: Thu, 17 Dec 2026 15:52:31 +0800
Message-ID: <20261217-batch4-work-v1-1-43f61b22479e@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
References: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

SlotManager::activate_slot() drops the supplied slot data when the
activation callback returns an error. The callback can have programmed
hardware before failing. In particular, AddressSpaceManager::as_enable()
writes the page-table address before issuing UPDATE, which can time out.
Dropping the last Arc<VmAsData> then releases a page table that hardware
may still reference.

Keep the slot data in a faulted slot when activation fails and exclude
that slot from subsequent allocations. Leave the seat unassigned so a
retry cannot bypass the activation callback. This extends the resource
retention already used for failed evictions to failed activations.

Faulted slots remain unavailable for the lifetime of the slot manager.
Recovering them requires hardware recovery support.

Fixes: ae047468e047 ("drm/tyr: add Memory Management Unit (MMU) support")
Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -137,6 +137,6 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
             // SAFETY: The SlotManager holds an `Arc<VmAsData>` as SlotData while this
-            // TTBR is programmed and stores that Arc in the active slot before
-            // returning. Eviction flushes and disables the slot before releasing
-            // the Arc; if eviction fails, the slot retains it. Therefore the page
-            // table cannot be dropped while the GPU is using it.
+            // TTBR is programmed and retains that Arc in an active or faulted slot
+            // before returning. Successful eviction flushes and disables the slot
+            // before releasing the Arc. Failed activation or eviction retains the
+            // Arc, so the page table cannot be dropped while the GPU is using it.
             transtab: unsafe { pt.ttbr() },
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -129,2 +129,8 @@ enum Slot<D> {
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
@@ -142,2 +148,5 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
@@ -216,3 +225,4 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
@@ -237,3 +247,10 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
     fn activate_slot(&mut self, slot_idx: usize, slot_data: T::SlotData) -> Result {
-        self.manager.activate(slot_idx, &slot_data)?;
+        if let Err(err) = self.manager.activate(slot_idx, &slot_data) {
+            // The activation callback may have programmed hardware before failing.
+            // Keep its resources alive and prevent reuse of the slot.
+            self.slots[slot_idx] = Slot::Faulted {
+                _slot_data: slot_data,
+            };
+            return Err(err);
+        }
         self.record_active_slot(slot_idx, slot_data);
@@ -262,3 +279,3 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
@@ -290,4 +307,4 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };

-- 
2.43.0

