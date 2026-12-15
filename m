Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324565;
	b=dDpoAjmHZI6w3wQHOI+HSIuIFn6DWmp/RM2hB875A/6qkIzsciIaeBKqUE6iJvqvFTtX
	 iu06RVlV5Cmdrr1H1qkr7IUEmAkqw/QFZbzv+Y/eoCKOJ62RdCXwRA+lEeOtJimUfzhym
	 myv18XyxV4j4rarF3GGN2FvXPk4CC0R3RLC2v0cascJNmwpBfPN1oZnTzMPkBoZHO5ows
	 LdV3SNhWv5u49dK3kPtXIJvvaWO648HGCwUxXHQq15PvbMFzavaPbaBQm6/BZ5QUvPl99
	 GyesQiAvoXtJHCkKNCkAwY3HwdopOL2ZgLxLnQwQlBIslIruD/CP3M+t9XbYy2uySjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hlPvLOw5IXR6w2wJIDzU60fenuSyP3yyPLXEhg75I8o=;
	b=kOd8biTNk+4V58trdEXPDEFmHhDeBY3TAxJcp8Szn2N9GNJGWujhUPEoG3/g6selSVBK
	 pPzpNki8HMmXxVS7Ii3VIKdETNTW33Jya6iYsbPM2KfTRZEXChzy8OOG6L8QhaYKo1PCq
	 r0yFIqcbhLGwlE6SsAt/HV9gAAoXN5tcWJl7u1za6gJ5I5IDbUAYnAn/o/vTfdPrGk6+p
	 9ICJWdZgsXXWiwHbEFyG4RDfRg4ClenFR7SDoIaEaz1o1D6EwsePv2ta0NmjWu3hguTPq
	 lYOzkWwHVPUNaab6wuvQNozV3z2SJiB0lseo3dVMpkycCDBOhhTB7WgHRo76HXQtdEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aanisA0r;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBD5606A31D
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 08:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aanisA0r
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso234383b3a.3
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 00:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324564; x=1797929364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hlPvLOw5IXR6w2wJIDzU60fenuSyP3yyPLXEhg75I8o=;
        b=aanisA0rhBsyXfyYa+tnPljJ2Q0wwTg0daV82BTfm07C4MXPXUk4KQ1HPAeWFZ75r2
         +9UQLpgjBvcx0ZpjD2MzptT/opkj6xWeQT99p4RP4MADRCAJy9PM4c5uxk4krz4/2gs5
         gGEJJBYrgapVk1GEyjEcwZqWA3RUEE3tBp9LjX3h8DaRvhGKUeHZLgLi91gjVm/Vm2Mh
         xvWiXZQUrPSZMWI94TBkUtJjlePlg495g+TI8idjAZRTL8vnDYMsCQ2uD146co9JP5uv
         oiA/d9k24lylInXKvWTzwxJaES3IDG53L3ARcHhN5qi4+JxN/v53X25FHjLa2UQ0wvrE
         Lwbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324564; x=1797929364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlPvLOw5IXR6w2wJIDzU60fenuSyP3yyPLXEhg75I8o=;
        b=vQXsIcInQJihac13Fk5EnJjKQqQmvf3VfE2jv2NUyWSVbdvrQDPWor8+0jDhfo5z7u
         +ooPKRvGyh8FamH6p9bCHfIqYb0TNCnuSG51wsRRzZgL0yyJKMyybUaxz4l+iB2UrsEP
         ptGwIO1xptgu1lALe+WGuCqBkJ3l2TvXs1Nv4kZcacwbT6NHk1gsjU41MJKh3FIkEzCZ
         +SUniDlkbktU1kWikDajpy6XVO+ekAitGDpwPrhmZ77RmiNtlySV+J7uveXsXIFh6iTX
         PsNz/tw6qp/XZaCYE2jzOHEPKjphcLm/QXoryCBkj1CpFTCp8pQfxX8uF7WFJsFkf9+2
         5w0w==
X-Forwarded-Encrypted: i=1; AL+hErH2rDnxkU4EcOW1i4s1vaIqM2mIrqYXoxBZQcmLDuZGcAwIKBRFfIMLR/YGzdt2tMfgLb12ejauXC6e3TH3uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsE97HpfdHirfTID9r/tycUu7NqZyWQtnvE8ojhYeCmLgMvkz/
	F7EqYJqodR9+iK4JWWddA5yTzNtMeEo+xPBT8mleIyYDaSdV4HPMmxZv
X-Gm-Gg: AZFdTZdIx/GfuB51c35YAI2IcQqeWOB4Hgdg/Jqto3O3ZtzfaOrbjhUq5Kt10BnxqsT
	aEJ8FbMk4LPIapYEznDK9KWNu+X9LpIXw38It+wvSVssp7gD+qYDEsqFZfRWs+BTSIE94dlEEZE
	IcfFrnvpCK6I9fFd3fu+SscpQ+jvuZ8rRjsO0fpdV4jPwT0X+8GWSMmUTp29GNrWHpjCRNBLu/h
	HBds4Gf3X3cTpVy2ah2J1rSGajeLXGi7qlM59tEAFCU0J7coa1GwTHp84syQHQCIx8e3GpLRCva
	U2M4lJy1CMVJvm92ph+cm4OT0RUl0VXtz6r8WtWlUQyDq0oLo2RezG+4yza59a295+mtcolqfYV
	YuBx65YgDMn0OXx/+EPzQtYUu0eflWSycjDkZUsDDWos60yF7gGGTiC2wBiJ0Zhf5S1XaHQ3Qrc
	KfQ46TBIz6nMmaJeCgf2k8GyPk+VlreR6qyn6WvRy3n9xVIhO7xEt4PcR/yI73aOVAUFwOwr+2e
	DozJ5SXDoE2Rdg764vpF5rwMc6ijtLWnz+sPGqWLHo/nV6Bznya+e8w3BPhwOz131rsLuriZl/Y
	aJVF9p7ljnDm1JaJdDankiZVE/RBMtwV
X-Received: by 2002:a17:90b:1c8a:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b931496b41mr1407663a91.26.1797324563705;
        Tue, 15 Dec 2026 00:49:23 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm14052664a91.1.2026.12.15.00.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:49:23 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Shuoqi Yu <yusq77@gmail.com>
Subject: [PATCH v6 1/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue, 15 Dec 2026 16:48:39 +0800
Message-ID: <0e5f9afd39505d47c38f6800a155dd7c85366f14.1797301594.git.yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797301594.git.yusq77@gmail.com>
References: <cover.1797301594.git.yusq77@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Instant documents inner in 0..=KTIME_MAX, but Add/Sub<Delta> only
asserted non-negativity under CONFIG_RUST_OVERFLOW_CHECKS. With checks
disabled, a negative result can be returned, and an addition past
KTIME_MAX silently wraps. A later Instant-Instant subtraction relies on
the invariant and may no longer be overflow-safe.

Keep the existing behaviour under CONFIG_RUST_OVERFLOW_CHECKS and panic
if the result is out of range. Without overflow checks, use checked
arithmetic and clamp into 0..=KTIME_MAX, printing a warning once for both
a negative result and a saturation at KTIME_MAX, so the invariant is
preserved without crashing the kernel.

Document the panic and clamping conditions in the operators' rustdoc.

Fixes: 22b65a40574e ("rust: time: Implement Add<Delta>/Sub<Delta> for Instant")
Cc: stable@vger.kernel.org
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1272
Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: Shuoqi Yu <yusq77@gmail.com>
---

Changes in v6:
- #[track_caller] on Instant±Delta add()/sub() (Tomonori).

Changes in v5:
- Use checked_add/checked_sub with from_checked() (Tomonori).
- From / Signed-off-by: Shuoqi Yu (real name).

Changes in v4:
- (unchanged arithmetic relative to v3; see v4 cover for test-only notes)

Changes in v3:
- Document panic/clamp in rustdoc; hybrid OVERFLOW_CHECKS behaviour.

v1: https://lore.kernel.org/rust-for-linux/179610727734.137620.3884652165779521586@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-2-yusq77@gmail.com/
v4: https://lore.kernel.org/rust-for-linux/20261204092843.253726-1-yusq77@gmail.com/
v5: https://lore.kernel.org/rust-for-linux/20261208075259.10310-1-yusq77@gmail.com/

 rust/kernel/time.rs | 78 +++++++++++++++++++++++++++++++--------------
 1 file changed, 54 insertions(+), 24 deletions(-)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 0782fdb06bfc..d59adc4d6eac 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -256,6 +256,42 @@ pub fn elapsed(&self) -> Delta {
     pub(crate) fn as_nanos(&self) -> i64 {
         self.inner
     }
+
+    /// Create an [`Instant`] from a checked [`i64`] arithmetic result.
+    ///
+    /// The [`Instant`] operand is in `0..=KTIME_MAX`, so `None` means the result went above
+    /// `KTIME_MAX`. A `Some` value below 0 means the result fell below zero.
+    ///
+    /// # Panics
+    ///
+    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and `res` is out of range.
+    #[inline]
+    #[track_caller]
+    fn from_checked(res: Option<bindings::ktime_t>) -> Self {
+        let inner = match res {
+            Some(res) if res >= 0 => res,
+            _ if cfg!(CONFIG_RUST_OVERFLOW_CHECKS) => {
+                panic!("Instant arithmetic produced an out-of-range value")
+            }
+            _ => {
+                crate::pr_warn_once!(
+                    "Instant arithmetic produced an out-of-range value, clamping\n"
+                );
+                // `None` is above `KTIME_MAX`; `Some(negative)` is below zero.
+                if res.is_none() {
+                    bindings::ktime_t::MAX
+                } else {
+                    0
+                }
+            }
+        };
+
+        // INVARIANT: `inner` is in the range from 0 to `KTIME_MAX`.
+        Self {
+            inner,
+            _c: PhantomData,
+        }
+    }
 }
 
 impl<C: ClockId> ops::Sub for Instant<C, Nsec> {
@@ -273,40 +309,34 @@ fn sub(self, other: Instant<C>) -> Delta {
 impl<T: ClockId> ops::Add<Delta> for Instant<T, Nsec> {
     type Output = Self;
 
+    /// # Panics
+    ///
+    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and the result is negative or greater
+    /// than `KTIME_MAX`.
+    ///
+    /// Otherwise, the result is clamped to the range from 0 to `KTIME_MAX` and a warning is
+    /// printed once.
     #[inline]
+    #[track_caller]
     fn add(self, rhs: Delta) -> Self::Output {
-        // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
-        // (e.g. go above `KTIME_MAX`)
-        let res = self.inner + rhs.value;
-
-        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
-        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
-        assert!(res >= 0);
-
-        Self {
-            inner: res,
-            _c: PhantomData,
-        }
+        Self::from_checked(self.inner.checked_add(rhs.value))
     }
 }
 
 impl<T: ClockId> ops::Sub<Delta> for Instant<T, Nsec> {
     type Output = Self;
 
+    /// # Panics
+    ///
+    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and the result is negative or greater
+    /// than `KTIME_MAX`.
+    ///
+    /// Otherwise, the result is clamped to the range from 0 to `KTIME_MAX` and a warning is
+    /// printed once.
     #[inline]
+    #[track_caller]
     fn sub(self, rhs: Delta) -> Self::Output {
-        // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
-        // (e.g. go above `KTIME_MAX`)
-        let res = self.inner - rhs.value;
-
-        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
-        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
-        assert!(res >= 0);
-
-        Self {
-            inner: res,
-            _c: PhantomData,
-        }
+        Self::from_checked(self.inner.checked_sub(rhs.value))
     }
 }
 
-- 
2.55.0

