Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651235;
	b=CxRIKnRl/orZGDwXpG8Hv/PbyleN8lo3uo5tbRQOzo1Al84IQOW11hqyjBwqyPHz6Qoj
	 VskmmGKkzfYkU3fGudj//MccVXg3H1cm8K6jjsYm1ujmf6mSsVGNLi9uslfy4tCW6IeQB
	 s7e8z0qj94iHJO1mLa1KG41BdV6ZtlfD0zbB7GPBzQlUwcBS54+Ed4ta4z7fMpvHwE5Vw
	 X9obZgnQkR2bhRUfYqAOf0/75ytBRhomZYfm8lZ3v2bB1b62BBMdZw2SuMsXEpCABGYqJ
	 aHCaVwd46npIT/z36uwc/ux2rH5Z/QyNO57VDwrOhk3XzEjbU3qj8y9ypGhys9JMUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
	b=ZyrYgXYcJyp7i6ZDktTzJ7CVO8YZ7udFI2poWud1ioz/+wO+/TGaBoZW3wYS2HJdgY3T
	 1NuW1vaxxT4aKossev+s/uXlP8HsXS6SWejLzFc8TmNME9eX5M764ANHksvV1YqTFa/RO
	 YuDTGnYVpgsFIRgPEFpCucH9NeAj1hUreT7G1ifDAmLJarAwO6SvKHmvrLdZyEXUfVabP
	 3ZSHHDZLYXrSyC/VLLD8WcEV0RU6EJcZkcPEGjyhO9yWyokoxoxZCo/xpl45tSB/V4TyZ
	 Re/mFjHO+IkSnJz3ZCDq2ohi3Qz9uLe8FNyuYwYe0MYt9MTDZfgmHs4H+eJbtoTabXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8DtFMpv;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6611A606A321
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 13:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6611A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8DtFMpv
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03920c477so29503895ad.2
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 05:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651233; x=1797256033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
        b=F8DtFMpvutTRQDsvwGUYV1wsneUeDK6TzSfSinHvD325GdF2fGDuvcGkiG/TL0HXaQ
         FmB6VdbaCKpn216mk6XUMbfruBBftX1DjvZ83M3IDkQglfA37dftgNzKXDzCFGe5Tgvv
         btEyOmsKvJw//9RknybNt0IuTLWvgcU0ubOOLx/urqo8ozxEd6g9LzwsMkDnwVp09+Ni
         H5H+R5rcJSltzbb/ySV9CcoMgPQVZmjqbrCmCS0H0TzdUhXJOBQJAJaGaMB08HYLYLR+
         +mFC7Af7zPrlNBn9fcPpvnEBXMPIuRdsqrE2ahbaiOD+lYwH/hcYEOtSat+dAmEEModo
         Qy9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651233; x=1797256033;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
        b=ciCN89KHvCTLnog+K/xf1nXxKTWxxa8syWUgqkGXi8xyxtPjTjrqsBR9OZakHooiwC
         ZHeT5k9SP+H5YTqMbdDIbBWl4GRolNJf2UPUJuSMKb0msrDobdAkJESX7elsGrBDqtPi
         iBvqYr9PSbLeFeiVcJ3CUuNK2s8Hpjz1w71gQ8sC0OtBXYrmYYh+EzrZbvqXMFuWTDue
         AzWr6aV7Fklf8aVWTpiIXMq3zlAAk0gosgnJ99Rk5QbGFEWpQ8voXd1zNSeyO/mnVFbw
         Jtqwg1C6GgFoxv/D+Bd/jPukhN432SOtEOr4z+XupTSjOfREl8ZOMBTsysiFQRX+eojS
         NvzQ==
X-Forwarded-Encrypted: i=1; AL+hErFZdumrfyNWc5DVyUB20xHplFKhm5yH0Ykfr2Hmms/9ByCXzhPjKsT+U8yw/24Nth35VOiSNxvyisWr+STkIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHggNLmlPZJvDq0qcDVBdAm9GtHgYvikrnVMQjniV247tDeIBMM
	85JEsSYVV4ZbJJPHyfQKIFL+dHX8U3bf8wbZJ0aIyZlgELOSEN92LupQ
X-Gm-Gg: AZFdTZdSVkn0L4JTRdkCaMWFmAtn8lRApBQlGpPAtxhxRVk7HjwTpnc55Grg+6gzGLd
	ii5yi3MpWTidkJ4Rl73s1dq9SMFhdnOvn/ApR91utrdGG5JJMQptZ3Du74oP+iJbRqiYoWIhKgS
	cqBke9i9FY+pRwFMYPr0BNm14OTxqPgyYEnlxr8VJG59QSTznETgqcFuWJbBaqFU0NZMWU9ddY3
	Al+63Uns2BXMDAk8GRiBn2hHw7v1TFbN3xQIS/YMqc52qfQ0wFC/y4nnhGZtW6WzJHk8l1Nhg6k
	P3PT34/VfcyeCuew+UllgVZ3K3GYl5NSPeaxJpkJQI1lpFSCjAN1prP76jxg7VEm9RayBeHMiYQ
	7pRwvA0JxOxTMmvijZ30rHmyOQfVmfzM6odT5pSaB4EmNm8eYkVg+usPW7vIC2JUeRJdhRxl9iD
	9+P59xgRo+3W3FUG6mLl4d4dxNK4I8rwvpA5X8rNT+j23uRO2L2CU7Ii7KmRnBGEyW5yVGPgGmH
	PweLQM8jMiaJRU4fzf2KwH7l6/4y0A8mKOI2dMiw3aegC0MTtPqp0Wi5Ss4dMHaBTbsbgDoCMhs
	f5QKQo6s0MNSoGKB5blQj2n/eOujgBtyfNoszfecoWRnuAnzAmd+MvIv4V7VCCMLT4NXU2dP66D
	SFSG6Fg2lNhufkJo946a3VTDQ
X-Received: by 2002:a17:903:2f85:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f1ba25a6afmr103227695ad.60.1796651233403;
        Mon, 07 Dec 2026 05:47:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21ba94csm40286235ad.41.2026.12.07.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:12 -0800 (PST)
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
	llvm@lists.linux.dev
Subject: [PATCH] drm/tyr: retain slot data when activation fails
Date: Mon,  7 Dec 2026 21:46:53 +0800
Message-ID: <20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0005-a0640523a1d5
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
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0005

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

Host tests using slot.rs reproduce resource loss on the baseline and
check retention, retries, allocation and eviction after the fix.
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -135,10 +135,10 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
         Ok(AddressSpaceConfig {
             transcfg,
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
             memattr: MEMATTR::from_mair(pt.mair()).into_raw(),
         })
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -127,6 +127,12 @@ enum Slot<D> {
 
     /// Slot is idle.
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
 
 pub(crate) type LockedSeat<T, const MAX_SLOTS: usize> = LockedBy<Seat, SlotManager<T, MAX_SLOTS>>;
@@ -140,6 +146,9 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     fn seat(slot_data: &Self::SlotData) -> &LockedSeat<Self, MAX_SLOTS>;
 
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
         Ok(())
     }
@@ -214,7 +223,8 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
 
         let mut slot_info = match mem::take(&mut self.slots[slot_idx]) {
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
                 return Err(EINVAL);
             }
@@ -235,7 +245,14 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
 
     /// Activates a slot for the given seat.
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
         Ok(())
     }
@@ -260,7 +277,7 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                         idle_slot_seqno = slot_info.seqno;
                     }
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
         }
 
@@ -288,8 +305,8 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
             // Preserve an already-idle slot.
             Slot::Idle(slot_info) => Slot::Idle(slot_info),
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };
 
         // If the seat was active, make it idle, or keep it idle if it was already idle.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0005-a0640523a1d5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

