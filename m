Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716440;
	b=w7LXOMzAtIuLu2eJokzFnyqZzjlI1ToMAjIUHxQQieBcS8NUCWH80dX6pXIKzvio7rqQ
	 yhHve0E921gJ7Dvog9a4aaF10BVCcuzIBm3GmRovRUUoQtl9SXIfGEtLdIaNHZtp9qvIH
	 MCIAoigZwaePUn6iGSn1InlVlxth5WTKkoWj/55YbIJ9wVSmsIiFAzbuDNdj2Y340bKUq
	 OpPpu5Fu45adOhGEVLzNpeRtuij8KiBeTwpvK/GepTiyAyKatgSbgKfLs037h/nJwUqaE
	 XR+HWWiZZw3QCmCJkmMv7wcCKjWoqZ1QDfeq0CXvGqSovBlq7W7zizOy/lRnTXseH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ic2PXfnjkLA2B7xD2+ipGewiBQW2PAGXBUz4MXLgtV4=;
	b=FY6h/yxZ/K1nYyjZgmPbUI5RiBV2Xw0scOeWrXEY0qFsYooGb9Wn+4upj56QYt0bIfTt
	 9P8Y3o0XqHdKf18Ot0FkDkoXXwD5JWTUZjRHaZpB5fx6lhiwjv7MxZ6pswZwqZ8JbHjyi
	 Oip+3tFRSf5AMqAw/ehxSmmb0jY6m/E8GJ/Gdulc+S+EOKWXIVvCsTQL2+WL9S7gJT0O+
	 5toFWUW42J6jURaI+wcp+j9F2+cPz2sSThQvefMRVJItwIA1FvKK+2Zhq7aSkdt/EWN2m
	 7zZ7VQVfSgAo/aglyCfhfUbJZ3QCspihdMMH1dgzN7cI7A+pWtchcG1XRhmCai+TS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuKxR8tb;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68FE606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 07:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuKxR8tb
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd69954c755so3509987a12.3
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 23:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716439; x=1797321239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ic2PXfnjkLA2B7xD2+ipGewiBQW2PAGXBUz4MXLgtV4=;
        b=UuKxR8tbb01jidH+6amjo14xm00iOm95nQQ7S02UHVy2RZZ+adxlhg4ir4Kh6H/+e1
         XAOvC4xEOMTaAlku0gLuRqnDafF95IVaQBItq6QonPEZsjK6KroX6Yxp9Ed46pH65h/U
         m20XyDaQ6JrWB2ouNtvoKs+5/NWFRZoAIWiFFDjfqDywpnb+6SgbBxJKLw7IgTKcgRA7
         N7UCXNK6r2EKg4KHfiIc8kVq5IyYabVRD0WJ+L3zttxM35xnlTiRFYp8ItDmUy0q7DBn
         8AXcMMH/3ubkeaGkO6vGpdW9jT/wd1U0bO4zevJTuoyCGFhBeTwTzdGHufKUOWAOO2iw
         DU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716439; x=1797321239;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ic2PXfnjkLA2B7xD2+ipGewiBQW2PAGXBUz4MXLgtV4=;
        b=YInnMr15XEXjIvhuwBA9GyZ/Ur/a8xLC/Vg+zaz1ra8kxVjDLz3NatA//PK0UKh52W
         uJ/UEuVnvjxa9axO2OvzOXZPuW9q6OSehjmZY/vuLU8m0ThmLr8rx9vnjzqHz8sY6Ixk
         d2XA32uEcfo0CYEb4+12ZKqUzs9vyCe7QpbkFAJjR530em5P9+BrOqhpkJTq/qEdOdRO
         4llFSSxgqaBu3a07pTXakk4VhtXTq7OYoLVI2DzXn+27+FEKA/bjuEUH4WXM2T7OPFIb
         B0iPRuco0yUyRtDIgFmLOgAB8bd5EQtKtunUEFDts3Ovy2sdalldaFOHaou0Yq8iOBbM
         Ii5Q==
X-Forwarded-Encrypted: i=1; AL+hErF4QKa6RkjJA88DAYdd9BI4ih9jfto5EdP7fEHAOb5Wiocg4ZV2QEIpuL7AbkzgQtS/KSEr0pLCTq22EF9bSg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YDZoRFtJsb40PCEju1EL2FS5MDLcMejXnNoTKJz5EDqv1RKvR
	W6UmBlzFvCm2+6Nv3+P5dwxUXJQHhzVuIYMG6A1uNYYDS/RevKnzTkwN
X-Gm-Gg: AZFdTZcrXhhcDWa/dNHkjxzhlqaaD5pUGlY+gJ3dsZVgrsK0XnGXrPSoJ1tR4+AdU+v
	opRGRDjuhwV2WvAe95OJw5oTXftW2cNQRqoMYlrBqacKbtJLIeAblb5BOJFinWSwP45vohfUFxa
	avEzXoY0awiUBdjdrnPaQnjJG7hMyQT8I3pf+tWzx1iRTbq9pL7iPeR2ZHRPjXeDXhmEWN/c+DZ
	WhzuMvnec8kGyJTR2C8UI9xhSP26U6j9bbMIlHg0UdTDXIdObqdDOG/lQNNvahbGaLSphs/T4I8
	TRJeUnfNDL+5XOePeiyznRACDaytrIA2VW/WY5Ek+HoZPSv5lA16pN6DewyJFW0hwNMOq9WbncG
	4FidBsuoNtxqVK3+82weEd4GfJNX4usri9LnTDC9wrz4UTtglJKfvXzWQs05IaluzaX8zuvg+iU
	YZuqdaCUBtDGsfZHrZC79tgnCSeb1b4HCpBBTk4EoVfs6Nmgvr42/vkeoKaeFgVMeO/NdXF3nMb
	U/yymFIwZUm52DZwQHIKzdQEL6BlkmNqOE9qODDeMymkYZ4kUp5zOjgZHhpX2Ue9tF5y46QqO7s
	wyZB0ZrOEKn7w3CgQIEFn2DdkMlkvVINa4yB0ZsTlJrgj8dze2HcVA==
X-Received: by 2002:a05:6a21:3a46:b0:3e2:6b5a:fea3 with SMTP id adf61e73a8af0-41563ee8c88mr13194404637.71.1796716438975;
        Mon, 07 Dec 2026 23:53:58 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm643004a12.30.2026.12.07.23.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:53:58 -0800 (PST)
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
Subject: [PATCH v5 2/2] rust: time: add KUnit tests for Instant Delta clamping
Date: Tue,  8 Dec 2026 15:53:37 +0800
Message-ID: <20261208075337.10399-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Add KUnit coverage for Instant + Delta and Instant - Delta after the
invariant-preserving arithmetic change.

Test an in-range add/sub path, and the clamping paths used when
CONFIG_RUST_OVERFLOW_CHECKS is disabled: a result below 0 clamps to 0,
and a result above KTIME_MAX (i64::MAX) saturates at KTIME_MAX. The
out-of-range panic paths under overflow checks are left for later
should_panic support.

Build fixtures in the test module with an assert that ns is in range,
rather than restoring Instant::from_ktime() only for tests.

Suggested-by: Andreas Hindborg <a.hindborg@kernel.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: Shuoqi Yu <yusq77@gmail.com>
---

Changes in v5:
- Build Instant fixtures in the test module with assert!(ns in range);
  do not restore from_ktime() (Tomonori, 0day dead_code with KUNIT=m).
- From / Signed-off-by: Shuoqi Yu (real name).

Changes in v4:
- Temporarily restored from_ktime() for fixtures (Miguel); dropped in v5.

Changes in v3:
- Add KUnit tests for in-range Instant±Delta and the nochecks clamping
  paths (Andreas, Miguel).

v1: https://lore.kernel.org/rust-for-linux/179610727734.137620.3884652165779521586@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-3-yusq77@gmail.com/
v4: https://lore.kernel.org/rust-for-linux/20261204092910.253781-1-yusq77@gmail.com/

 rust/kernel/time.rs | 54 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 29041afd9b4f..190ee2db9e8c 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -977,4 +977,58 @@ fn to_jiffies_timeout_saturates() {
         let negative = Delta::from_nanos(i64::MIN).to_jiffies_timeout();
         assert_eq!(negative.as_jiffies(), 0);
     }
+
+    /// Build an [`Instant`] with a chosen nanosecond value for boundary tests.
+    ///
+    /// `ns` must be in `0..=KTIME_MAX` (`i64::MAX`).
+    fn instant_at(ns: i64) -> Instant<Monotonic> {
+        assert!((0..=i64::MAX).contains(&ns));
+        // INVARIANT: `ns` is in `0..=KTIME_MAX` by the assertion above.
+        Instant {
+            inner: ns,
+            _c: PhantomData,
+        }
+    }
+
+    #[test]
+    fn instant_add_sub_delta_in_range() {
+        let t = instant_at(NSEC_PER_SEC);
+
+        assert_eq!((t + Delta::from_secs(1)).as_nanos(), 2 * NSEC_PER_SEC);
+        assert_eq!((t - Delta::from_secs(1)).as_nanos(), 0);
+    }
+
+    // Clamping only applies when overflow checks are disabled; with them enabled the
+    // out-of-range cases panic instead (covered manually / once `should_panic` lands).
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_add_clamps_above_ktime_max() {
+        let t = instant_at(i64::MAX);
+
+        assert_eq!((t + Delta::from_nanos(1)).as_nanos(), i64::MAX);
+    }
+
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_sub_clamps_below_zero() {
+        let t = instant_at(0);
+
+        assert_eq!((t - Delta::from_nanos(1)).as_nanos(), 0);
+    }
+
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_add_negative_delta_clamps_below_zero() {
+        let t = instant_at(5);
+
+        assert_eq!((t + Delta::from_nanos(-10)).as_nanos(), 0);
+    }
+
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_sub_negative_delta_clamps_above_ktime_max() {
+        let t = instant_at(i64::MAX);
+
+        assert_eq!((t - Delta::from_nanos(-1)).as_nanos(), i64::MAX);
+    }
 }
-- 
2.55.0

