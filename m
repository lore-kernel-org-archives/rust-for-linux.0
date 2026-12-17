Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494012;
	b=e4c/YusuzQu3FuPydPKUibEsvAHBi8jbZxijfxx8nqyH8bfgq41qehAmqs1eNl9IhWIV
	 EF8uuGv1/P6FOqgaRuaFRtK5zt/FzRu9iAA+p5hbjuOVLVj9rDgB6BSeFD75Eol4A4VTM
	 WbR7aXqk5YlWT5AY4Y/DdjYDPKZCUWLf34swtukdVQASKJgb0sZ9RW23opDRFFuFFH+5b
	 8diVGn6PhmTlgIBZNZBxRrdz8pZA8VXSYBO9xUB1r2HriKsNnG32kbn1eYu7MRnoq2Um6
	 IGrIq0aZ5KAlDVicERdcRHT5kvlYaadXolQJplss+5CJwy+m6y0mljPVD5eveDmEGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
	b=SmyiQ/Q8GWO2gyKZQRyM1H9MYeYInkqlkwaBOxlGwvA4jNAhxAFmFANAhFBMQZ3FHvjh
	 HHWQzcP83qGG/sIQJC4uLyOY6Dui+sie1JONV1Xzsyam8ywXw4inqQrp8WS0s5zu+ZmpR
	 qBM2DSSX3LegyEIjWnfXhFL6M8TYqKjd8bCeBl5ErtmQz8LppDecT9c3xkKWUrrhjkRRB
	 WTFt+S8Y1cy6Sebi8ZCewmFB1/idHP7R0oyqA+YmQkzR3oPNuJGP4hbv8dsAoDiGxUxoC
	 dbAMhZ/9ES7Oc/UXHwii4j/REbByyVodCaGQXwX2VCRX+0ZPGPtFGOGrZbSWi2I7uug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iS7CoDnG;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEA3606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEA3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iS7CoDnG
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so194877b3a.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494011; x=1798098811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
        b=iS7CoDnGGvIjQP3xfE1IV0NEnwNVOtXU4dRMVb1j5qj7gQuAsymGwAeSIqVxJCbJhu
         YLewNKiLpASMyQsAPqAFG48/wh61hBIZP68BnuaznsLhHipoBkF8iG+r5kqoSBSMlxH2
         LeMWlZO1y7a+lIQWlxk6jCdJGkQyZrFjJF0qb5xyGkE+BwgrvxWftE4ZUWFPUZNJTzTv
         Q1GJeG6HRtaT4sBlMmMwTPxWUjMjNiab0sI8WIYeH27gZhl78p7TAJnk8Gr/tW88zIyU
         QlrUTmVMUgII6QzIkiBNQUuKKfY2cUL7vNwE0WOcvHoP3EE5oKjVmChKjJ/j+NNX3gjC
         v/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494011; x=1798098811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
        b=X8+cT+F2v8jqBd64iXQKk+bAzWLuBvJ9uVOcK4NiH6ufCjD1rKAbBlKgTeLmt06fZi
         NlHgFHBlyhr4b+aatw2E+Y1iQGxNuAZcejiNaY+95rDztw/skrASAxnZut97XlDmdpmM
         TpVmoTK0Aj2J+Wc30MOuykiwP1bqhBV7dFH9SW22H9WMpYRdBlaRx/AMVwdp6lZ4QUjT
         CuySGhff31PF4pibABpYRyyJINO4L/cHsZH27ZP/LrwLXIdWP9T/GBDphNh1dX9EA4Dq
         KxUDiKULJ+8avvvHfUYZ8FpbzxpgnDoj+0vqJjuC58HNH13ro0L/J+Nunm0MuxGQgqtS
         8fwg==
X-Forwarded-Encrypted: i=1; AL+hErFtaD5UUz7DX2tvWG+WnFh+c4DZEa6K2CRg72Gy943Rqo1QCvq9t6LsOA6Csu5scNXhLsYwc8P7ZRsY+uGAPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBFixkohTOTVvi4Wj+WeDIGEGlOBo4hbBOOTzgBHQdv1NCLWc+
	FCY0qKFs2YTjBgfCy6wWbyO9Er57fBSUN2AtS8cSuJG7pEixSYwuC4Q0
X-Gm-Gg: AZFdTZfLJ2ldimsBOiXn4PpF7nesCs4XrLyIi0WWRMRDRK6NXyX6EjkzWhVyCFw8+ib
	7EdVqceJQsKhkTjPzBXQYeFvla1xxkswZBDvhxZk2CGhCGOi1aeI9nf6QYnQ/q9kQF4mmqslMpU
	XIWYrRutXAV1zH24SYDlzrL/UpBzNDpSUT62NuRMYTPjLjD3sSM3CyVgwifNUYaQRYauOwlG4L6
	wwTRk2D0CwHKiPxzoR70Or8a7LvdC1VlwZAcb1bsASqgsiYJuZOBtZg/1VbSG4yatKsf3wZj2Fa
	IriiDV3TAGF55e2Vs9Kulz7WLv8ml7QqMbZVVwe351ZD8Ps3U4J9KE+Ap7TEF8DrGuToLLwTBeq
	nQOuWkf12XlWxHPaGQ2jIdx8Pz470Qk+P125Tn/WKq6s69IvHw65MisTrGVGO/3b1/UYVjGP30m
	3tnwiOL/Ak8kq9lYd2PvVNdteyyFdkdkkW7XQPg6qVy90I8oaYNC9kz2OxB9r4ngzDU7V88ILmY
	O5ReP+gcm+o72Qld7DBmKhnbAOzFpuOuvma9TMzoufRG2LKhDYbxhSarZNOc01ZX5O036zn2/+z
	yBs2CYDGu0stbN17/wXhdjG+qKoqJetkH7KdZgNZ28aTjA9uEfNp4DVf6B0wGCrhLwZMVv/k9XP
	tAaHBCz45vzX81SflelLYxQcJj3y9mCqPECcIX9ASZjqxPV8=
X-Received: by 2002:a05:6a00:1f04:b0:8e2:3cd6:4243 with SMTP id d2e1a72fcca58-8f21091addbmr774638b3a.22.1797494010955;
        Wed, 16 Dec 2026 23:53:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:53:30 -0800 (PST)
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
Subject: [PATCH 2/2] drm/tyr: stop polling AS slots after a command timeout
Date: Thu, 17 Dec 2026 15:52:32 +0800
Message-ID: <20261217-batch4-work-v1-2-43f61b22479e@gmail.com>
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

Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index cadf400d2f19..3522444f3674 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -150,2 +150,5 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots whose last readiness poll timed out.
+    as_fault: u32,
+
     /// Parent device used for logging.
@@ -179,2 +182,3 @@ pub(super) fn new(
         Ok(Self {
+            as_fault: 0,
             dev,
@@ -217,5 +221,8 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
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
@@ -223,6 +230,30 @@ fn as_wait_ready(&self, as_nr: usize) -> Result {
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
@@ -253,3 +284,3 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
@@ -296,3 +327,3 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     fn as_disable(&mut self, as_nr: usize) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
@@ -396,2 +427,4 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
 
+        self.as_wait_ready(as_nr)?;
+
         let io = &*self.iomem;

-- 
2.43.0

