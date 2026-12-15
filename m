Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324592;
	b=aZQWTKQId7g4LtHgrwT2H+HfhJmGso5NPXyBv+6D7Tn8ufh7zRdKd33DGNnkd59ARXUb
	 k2EKVpiTnBZHj26RGGKiMrlrdk99YhEhKTySJ/6gA4CrxIB7Uk6M/oLCN70dByujr6G60
	 bDc1WknKfr0Qi5NFYRYrIxOa5i2EQN7y6kwouZ5mc21xeuuUwPXC/SjBy5ck8P7zNXB6H
	 BIt5G/Nl9X9qWQsgXKVwIfFbi4PBY269XyX5ko7ADtOlI383+MlrtPtfLXrCvfKLLd+R4
	 CEc1sS5LtCkoAxTYNZNRSR5z23sxM23o6Mpkkdru6AOz9Iq+JS6ZyRQtRGGog7hu2Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gC2uMI+GZGWWc5lRjFdcKbVS5Eitfdi69onQsrS9kbc=;
	b=fBDz1CEt83CnJ1K6Ln6s2Ltzx15OoAZZzb/CqKui/K2okm3T7cWReRYw8W3nKKn5URU3
	 970CVbTYBBUU3Fv1pMOW/GWWuRdNvp4HO32VMVsdemClKJrJva0uciSEfOd0E1z1zS388
	 BdGhUVHXDWCBmrqgZthqunKMp8acrjFY5UxqEuHzO4oonoSi4Nj2kd0/2SyAL6GSGOX1F
	 5rX3UollBXH7xx2n8f1Y2k5khq9ZAnE9cMRK/qoy4a2vQJmYb24LNcbfoDdEn0mbndl8t
	 6UlOUqYjjOY2ckWtS0BPFEyul3X3AtnJtHf7UT/nD8rI9K4DBK1HhItGX2Ja3dZtxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnxIqRFp;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5865C606A31D
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 08:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5865C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnxIqRFp
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso227156a12.2
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 00:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324591; x=1797929391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gC2uMI+GZGWWc5lRjFdcKbVS5Eitfdi69onQsrS9kbc=;
        b=mnxIqRFp6/UqlBMJDlWZcwtWN5ximV/tq+23QrVMxHbVFk47M69EceHtNZk4u49rFC
         9r27e5qzFKsCCNRkq3h2sIGY8jnvheLiBsA4AaoMbgsNNyjHCir6RwhV5amHr73FbFqx
         aZqIlFxBB+i+L+lxQuRqyFby0+oBPLMOLgSH4maeQMzS49fvsV2ixB7CYvCOC9jb3ODq
         0hSR/Lwww6FT77SFToY3vAMLuwP02viXZ9wo4J4ZYaib6cKv8ubggt0MvtxBzitwA9um
         Y+lu6Qj6EcFEPBFb9egqKrj/N8CBzt2eKR6QHCvetGoNWZqGmsQbQZIoKRHoCMGKoqpO
         w52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324591; x=1797929391;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gC2uMI+GZGWWc5lRjFdcKbVS5Eitfdi69onQsrS9kbc=;
        b=Q8QDznOCupOYLydKqBArLvmIkJQK5m6B3jxY3upvU6hl+7tm0p+dpj9Q7N9dG41shn
         cWV5XKPs0v19JhGbmOZhUEsghRCVCP6gEo2BQ1ucUozos1cV1dZYo4Nom3ohnAo22I7L
         vOfFKs3+0eU8PrZ9AltEWGsmMhhIXDlnZJQDZVBjGUV7fc2fhjV6m0dibHSY2jpUGyM0
         zCR00V0u/ZzogCjgswGJTOvJ+UVv5NIExGQfKFN8GtWEG9GRimcSeG8ZZAGccoI3hSt4
         RNvuSwFKZouzbwUAs7HfWs6Ttb4/DMrCDIbCIonD7bUvbyDFOJzrziEPEB2fpsVFjOjZ
         QeYQ==
X-Forwarded-Encrypted: i=1; AL+hErF9l1BXVc9Y2uKRphoYr9YmAATV8RZFJsB63UH4lFu9zFVKyjjqq0OsR6L/E07kmwTL93uASHtQgBoHQLysgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc0vgHn9xZe77akohb0FrPR9Tj3GbLb+AtVo0xziPXjoq5kG6G
	NEjKh8tPfvyo2odPMiPqLeYhADg32Sthf7diiIP2KuuuMbXoqoXS5zRO
X-Gm-Gg: AZFdTZftktTCaXDLjaiv2xhR5lEmkTdqtqLlHOzEIPj7R6KK+aMcax9Z+hl5p89Xus5
	Ao4u90pCgKe3F37RZ3wM7bkfT928KDQwCgWvPoPc2/A//Mu/0/zqEpf9EmrgUy123H+pcv6ecYl
	yKauZgR2JtnbwV3XNIo6T1QfQj0JzMEClWzQggnm34AtcP/cg1jpkKmOIIAUsrP/s5toJkL0vc2
	48q/3A2FmQnyN69XTfWCKO3fEyyWQ1tTLDtTerMIRLzi5nSf8a1bK5KpIDfND25qwCSblSXAjUz
	YKCeCHNuJbZ167Zilkxxv2OAI9LwOLvKcd4/ZyBDgQHY8HplJ4caz2QvP3EtqM0GZM+IHJx4SMJ
	R8StwflOZpwyCNHB6+plLwuvQzCcSc/Jsty2wqoNldhEFaGWpmbkqqiSH5APbJuPXUlD72kAeP4
	yzWZHHh2miZM/ykGIBMehgl8rcEO5AYDA3rMXdXdz2CkgUiErcXje/7d3CchBEr9FYiFZfp1dEY
	rqFBwBzW59stxN4Yf1IBPmAzqkAyN5kBnF17VAwKEEfZ4oqozsnEOrwuPdisrlHrMP58mG2frTs
	vdwtPx3WcIlD/zfjbR3n4Z7dwyr20A2J
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b8ea00f5c0mr6273388a91.10.1797324590367;
        Tue, 15 Dec 2026 00:49:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9aebesm12112435ad.43.2026.12.15.00.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:49:49 -0800 (PST)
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
Subject: [PATCH v6 2/2] rust: time: add KUnit tests for Instant Delta clamping
Date: Tue, 15 Dec 2026 16:48:40 +0800
Message-ID: <8a14e77cfff254bf448db5a763b7301571579e67.1797301594.git.yusq77@gmail.com>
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

Changes in v6:
- No code change relative to v5 2/2.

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
v5: https://lore.kernel.org/rust-for-linux/20261208075337.10399-1-yusq77@gmail.com/

 rust/kernel/time.rs | 54 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index d59adc4d6eac..214518352464 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -979,4 +979,58 @@ fn to_jiffies_timeout_saturates() {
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

