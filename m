Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803145;
	b=bkT427fmgXNtfeCtJh/wvsTUHM3PjPfDQE30whUq46rmLV4KA+SPq7c/+qg6kdw8S38e
	 UOpL+lv5qHv7x9aAOHeN23eLtwTL46xvjeQ08roX8xP/0Ax7zPfov4O7xkO+NdW/SP6XE
	 HPbSrllHVLUiLCOY3PGVX4xsJDVnxNDNnJjs6l6pg8iR0scSzO96cnXjUxAqzRXkZYWDi
	 AtmiorW9K7U+GQwBzCLJ1aAmZNRc5gfMmxW0F+TqSPbaInmtqHGVjTabmVcmrHVjG3DOO
	 rhTJt11P0gPcta1EOb0VDssPDpxwA8agpTZeIij0YYsNVj30XNKNwbsVsL1mRdKYITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
	b=TZqzA8L/WPyiBuVLP6tBUnhasGdK9GsRe6gmGyTmaT4DlooS7L7oWdJNCbTvFrjyipjM
	 f6ZREpci2Bk5d1Q4/2mvfWyz/lOe5xT7l2LFUaDmDLh+TaFZ43c5gexH5D8gd3ayho0zI
	 HSnacVQlEuPDqk/9lHVA0tPrHFlfvGrSNHhHZYaFlGM54RteW8j0fZGKWYwD7Qb373uxJ
	 wFqUY+j4QMUuIBgZwZKnat7RNr2egBeE29c0iQavI0dHwvP6IwWaE69xgqHfBpmQKepOi
	 5Heu6ilQrKhIgoXlNErxjjrQ5Td4xn6pbGck5d579K5ajklFKxIKj1c7lb1Z90EHfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ1EGE8V;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C08606A330
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 07:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ1EGE8V
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso340152a91.2
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803145; x=1797407945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
        b=CJ1EGE8VZG2OzkVUOv4PnbTbf9dOE2JnWonj2iTTayO0CJXLvlW0/SIkRzzZCR1MAV
         iSOWgM7BMY0Y6WmOmDPZr7NUS1/JYteeunWsX4E9e0ICq2xhSudcxE5ppNQSZIzq37XQ
         gzZK5hggqGiTEvMP0VEzUOSnJ75fW7MuRJQAfK8h7LbqM/PTUhfBPCnOoP/v5LMc75Xj
         iSBwj4yZF1CZehqvepJzfDPWD2H8VaGxxnbT1d2tCN+WgIvbUxp/bARILgT93V4eZ5LN
         RTCc2eDuRkm0z2tWzR9KCVjE/u5ocJpZPnpqEJtCvuozSN8pkZrGez7bPtqMDJmxuo82
         8GgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803145; x=1797407945;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
        b=MKwGhfePaGMWZ4VKs7sRPA/WQSernG+JnSkqVpq7on6MvuWbvsHXh9vaW71Hq/cQKk
         7Jls/hWkFzdsDq6xe4208HZmBO76Ok3UMc3M/XTun0Npuysu10VYktDkiFgPxCjiHnhP
         OJ3fp0aXj3kCWHQRozHhVUUYPjj4h26/fLJ4B4Qy5E4sm+cAgdVTmms3yLp9oIIjCfIG
         tW2lbJq1OTZAHzCeEyRtUyCBrrnU59yTGOYUcjulqaxaG8oIRHsaKldg7lWBy3r0jtOM
         hskvhKAjtGppI+IhESu/1AWsIK8n88pCMH9ucGj++gglEpExTPPxH+AAqj3e3UkFCUaz
         Tzdw==
X-Forwarded-Encrypted: i=1; AL+hErHG/IW33L6rQW6f6qfZPmVgkdIsFe49F8rCH7Vd7LIxAbkF7559J7LBYq4uWaj6rniiREdTKynfYy38z/RTDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQM+vZdwCXezFCmkYZgIBhXZOMZa/jgymMwKMTrIzNXQ2bJOzo
	/ViaeoPKHMQBCWo1iwR0tqvbyoAGFu910keqwQuzEGU6YwQGcuuDv3Cb
X-Gm-Gg: AZFdTZe7qjAql2R48uU+lapftPe84N/bOS+NadjVgqS9nBCxHCPfdXd1y68s/fWJKjr
	X2R3ejA4ivTLSSg/xlxOIQM38PAc+Z7jaT+58WewFbCG+DRZ9IROUDnEoe+gewfPijG2zxHYy1C
	XXPDUCkmHTkdTgs1TUfZt7t0IldzyeMO0EB+3TZYS64fFnNv9L2kGvoR82VkfBX21ktQ4oHYTTc
	NLjOPs52qnq5aZeLx6ZMSaFnoJ7BPgerm0NJMoP6v/D1MbL5VGPhRVhUhGZLEFzSZ2VXA/8PpM9
	b5I8xg2sQ9WDA8jPX9eQHNwj9yPrQqxHE37e5wLntR3t9Fb7RMISpUzRPHZUExdmMyhmo9Ag5/C
	z8eQiEymhEm6PQ64aLAY6QGMDRxrzNPTzQUUZ1k6wHzWEJoqrWOr0HFJKqrX0RJjySwGhuQapA6
	STG+/kxhVEz0qWgTRJja4USMN0QQ6GITHn1rBr4tzSA7eeWyiA09G6LvYOy0/jDwhWyfL/nNhaC
	chQDeSkKpXXyNE8QqHzgFU3YWxfE/y0VAFKldiC/cGrXc+9K8nxLsvMHSLEAw/lt+cdfqf8titd
	u4i57v1C/8m23Foe2LQi7MuDtH7hRv7WqwzYxeQ3TWKOe92BaL5Cv95SbSBc3V1Wo1cv0W1iZoI
	goeW6vd3J9LtZHWKjZyw1zZFs
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b86f6ebdd2mr2281601a91.24.1796803144556;
        Tue, 08 Dec 2026 23:59:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884ca7feasm986884a91.12.2026.12.08.23.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:59:04 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>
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
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v2] drm/tyr: stop polling AS slots after a command timeout
Date: Wed,  9 Dec 2026 15:58:48 +0800
Message-ID: <20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0008-8a3b667d648b
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

An AS command that leaves AS_STATUS active causes every subsequent
command to wait for the full 10 ms polling timeout. Tyr currently has
no reset support to recover a stuck command.

Remember slots whose readiness poll returned ETIMEDOUT. On a subsequent
wait, read STATUS once and return EIO if the slot is still active.
Clear the timeout bit once the slot becomes idle so that a late command
completion does not permanently prevent later commands or teardown.
Also recheck STATUS after a polling timeout before recording the fault,
since the task may have been preempted after its last register read.

Check readiness before writing the AS configuration or LOCKADDR
registers. This prevents a retry from overwriting parameters while an
earlier command is still active. Validate the slot before accessing
registers or shifting the timeout mask, and preserve non-timeout errors.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0008

Changes in v2:
- Check readiness before configuration and LOCKADDR register writes.
- Recheck a timed-out slot once, and clear the bit when it becomes idle.
- Recheck STATUS at the polling deadline before recording a timeout.

v1: https://lore.kernel.org/all/20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com/

Build-tested rust/kernel.o and drivers/gpu/drm/tyr/tyr.o with LLVM=1
and CLIPPY=1 on Linux v7.4-rc5 (fe6ff8d5d675).
Ten host tests extracted the actual AS methods and replaced MMIO and
polling with controlled inputs. They cover parameter writes after a
fault, late completion, recovered and stuck slots, invalid indices,
register errors, normal commands, and slot isolation. All ten pass
with v2.
---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..d3ae28d12a03 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -148,6 +148,9 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots whose last readiness poll timed out.
+    as_fault: u32,
+
     /// Parent device used for logging.
     dev: &'drm Device<Bound>,
 
@@ -177,6 +180,7 @@ pub(super) fn new(
             return Err(EINVAL);
         }
         Ok(Self {
+            as_fault: 0,
             dev,
             iomem,
             as_present,
@@ -215,16 +219,43 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
+    /// A slot that previously timed out is checked once and returns [`EIO`] while
+    /// it is still active. If it has become idle, its timeout state is cleared.
+    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
+        self.validate_as_slot(as_nr)?;
         let io = &*self.iomem;
-        let op = || {
+        let read_status = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
         };
+        let fault_bit = 1 << as_nr;
+        if self.as_fault & fault_bit != 0 {
+            if read_status()?.active_ext() {
+                return Err(EIO);
+            }
+            self.as_fault &= !fault_bit;
+            return Ok(());
+        }
+
         let cond = |status: &STATUS| -> bool { !status.active_ext() };
-        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10))?;
+        let result = poll::read_poll_timeout(
+            &read_status,
+            cond,
+            Delta::from_micros(50),
+            Delta::from_millis(10),
+        );
 
-        Ok(())
+        if matches!(result, Err(ETIMEDOUT)) {
+            // The slot may have completed while this task was preempted after
+            // the last status read. Check once more before recording a timeout.
+            if !read_status()?.active_ext() {
+                return Ok(());
+            }
+            self.as_fault |= fault_bit;
+            dev_err!(self.dev, "AS {} command timed out", as_nr);
+        }
+
+        result.map(|_| ())
     }
 
     /// Sends a command to an AS slot.
@@ -251,7 +282,7 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
         let io = &*self.iomem;
 
@@ -294,7 +325,7 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
     fn as_disable(&mut self, as_nr: usize) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
         // Flush AS before disabling
         self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushMem)?;
@@ -394,6 +425,8 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
         // because log2(32 KiB) = 15.
         let lockaddr_size = lock_region_log2 - 1;
 
+        self.as_wait_ready(as_nr)?;
+
         let io = &*self.iomem;
 
         // The LOCKADDR base field stores address bits 63:12, so remove the low 12 bits

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0008-8a3b667d648b

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

