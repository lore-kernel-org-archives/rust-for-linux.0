Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183481;
	b=KQkUD+syFylW51NsL+YrLKCOdAp0/IAzl9FqZsLR/rsORXSN5X1y9lcEbGcOe0v1EQ5n
	 K78mcwUuUtuMGYjryoTKh2TMi6j7MpUGKyxwLvMcjKBeyAL1a/SJc5E78vnsPmUzEC3IF
	 P1nSpHvXjZmBoT+77Cz2ATrVc58RWVKxirTu4q/QFhbAhDzeChWKJJs7st6i52oEEifVe
	 rfqjxVZB7klat3zmV2/cw2v8rxc73+gTkkShSpRknyH/qqnSlb48B2sz4SVd7hXE38yHo
	 n37lyPVN60OZnZb2+m2NI5Hu+8i3HnxfMLvFseDGf9VRhmWxUEM3YWny/m4ErtR18SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
	b=3+a6kFxQvjB4v4yajBiwBUPQ6t3yOU2GmPs9EP/8PqQ12T6JMT/cIyDOUqGkupk4UGnz
	 BuExqjP3BpQR74jdphMlxxCcC9Sx4SLHmS4b5uhoVZOAikfLytpLyQHC2FeveGsjJYjV4
	 xo+KhvU8XAtBgKgdEy1v7RB/1hemJZe49fEaMO/e8kwk4oaA2tdx8/IWpV+WPfxcet6fm
	 AA2DYmIvwcVG9dq9MrtIyUup2FbsC1/8yox6LOexUVPvxbaY9AgLnbQehhQvahOYsVO8J
	 JvYMWRAAIQ9yeYNMJSVi+DZyzV0UtEkdXgyyQQqJ0CD93gn2aLznBWNCw+o60gkqwOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBhhHvlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632DF606A32E
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 03:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632DF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBhhHvlw
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9588421f8f.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 19:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183480; cv=none;
        d=google.com; s=arc-20260327;
        b=lGoUz3h/zYKP7ifGjXyI69DpdugWALjaJP7kPd/vL+szZAJG/JS5WrfQQIoymrc1Vq
         Qu5ceB4h3Rl6LNpw8x2o0xUtMNtQLRqvfLcpGNfPWdLUG5Xtt0brRgCNwM46k5kiiVda
         7YxMPREkT9omRSbcr8sdopbKUx0LAeBTf8Rm0hWvrrqDNdwWP65cO0ts6KvDM+zp0cFV
         /FiWqDusFJ3LU+rVrhZPqmkt2gHHxTFgCa6DN3IAZkH3bscmjUzvT1kQMalgxswBvwC7
         Yi0EGx1pXQGCy1LsZgGum8iC3JrGxXvT5lhdzfaVdU9QpUFMU4CJD55fxdlZmPKDLUiW
         FTSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
        fh=a6y+Vwfp9ol+rmMYZcDxzq3PcQVooj8uYsNMF/9t340=;
        b=LpPHKiMQGZezlnKEZGgf3rnq89iSLoRLmF1HmuHw8CcEOYmPIV1e/6+g8M70HzH6hk
         FjeytLkMCGpv0zWAn2DUQSnJx5dN5Uyuu7KgXpEOKbyjNSMl9pia78KigzKDCQWaEi1s
         VCEga/WwHauepJ/2nN+UzMqlJ4h3LsaphLGcdQp2lJ2g3sFRlSpc0KpzHQgb5Tf8/wl3
         VFOGUyTRBA1qriNarNBs6rFlZ9Xd+ptvDOsXKZnggSntNjelGxOzSm7VDHMASnJu2WCa
         4NusMPk8k65lsCP/9mpaGrCW4giPYVnRWNnT5y7kiX5fZgpNT+WYoS4/ilbaG0j5fEe8
         CD3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183480; x=1796788280; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
        b=CBhhHvlwknjIuuFDz3hWSsuxUyz8yXWJqFOLCg0zNYKo0QdR8zTJoc9e6KFxNsm4jD
         pH/2hUfryl3xZVLhtsjMBEhcc8xUk/gd/rp/4Jsh7SgUD9GyKmYTZ+zbNWK5y54MJxW5
         RIMm4ZWR6lMklx75bC5739PgeMlBgi24l03bjDwMpoZa8NdCfsKzhhxKb4FWuTDtrDTN
         vzM2ltTdme1I1xuz+kBRbyf+WYSdu9Gq2OAzx+JSHseEyUu0CMapv2He4haZ3smrGgw6
         j+/faA3Lra0tZ9Cz0tr5KzMSDy0sFCp0AzSsDpSfDlYjluQNtMwCWVr1OMnus4A1pzkb
         KjLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183480; x=1796788280;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
        b=C76QXP/Kqy8m8C8N0fI7DQjxtBF1ALcLL5si0SNNUttRJqDc7XjA8uPQbRuSgGayED
         Z4oRsi5KRAcXdoz+LV1pxmbCrPiOYXqFJxqDcJUMPLMv0I87tsPk6KasBpIuAgqT9KWq
         I7zIK8vLQcFnXOBuo7f5rCiEi9qGOib+cCBW/xxkeT/baQywu7dh/tAe9L6C3ULYdjPM
         K/zBm8vmUAMzLcA9Pqh/OSNIvBuhmYGyfleF9Ux6SEcBHRtoTrW1e57+03DyhCOIH4wD
         wo/kcHKp876w5FE+QiDtnCGNBHDEox61mgeM1mu3ZAqjb0eD6qc3JudhMk8CMfoGAtr6
         n20w==
X-Forwarded-Encrypted: i=1; AL+hErFVc2W5NuOIfnrgMittMlMnAmxkSEEDwMK9qfkF3lkboFj8xZwZ7JC8N5e0PgXRU9lioY6r9Y4NY5y1YGvCyg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8aJyvWUENHtKpYecHn2y71GUmnPZ2zta2D+11vrEn3q5+P/5d5
	HUqcuS28ElgWCPlSZTxU0+2aqJfdABx2vFJG6TN9JgISK3LfOySl2QUx1FH2YeEpF5qTLArIHDS
	0pJO6lUh8qt0adoXBcB5QKP5VDwkUvJc=
X-Gm-Gg: AZFdTZcTq15AXj//qApMeJZB5ups9pfWBwLQi7wsiJgPKN1lWZ4+i1920hxC2dXiDT0
	Eju9i2G9Xbx/e9W/Jam1TVjTWOPwGbo8Pj0jX96VJhxRNeADUAlzaskDt1MOrdV3GvUH7HVLNfO
	IJbdGxFuB0TjFPXBprq16FNUawiiS/oNqhSaOsSyTBe/fGpBrBCw8gr3efKb5dnmd5OyB1rKV9P
	HTtnH1W+x6xBbI8SWbAbqk0XprOqvm0v48FL/rUqPJy4zSGEAaD9FMVL9D6iq2rBQCRqBXhPNfU
	wrGCpWA7lsG5DxXyGqsTD/vmfvtcoyMOrPZPfpIdlSJ/6E17zbGuV011maXfeA1YGL8Z9md+YmP
	yWrF3x710jpv8GO/Wi0ADIczw4fLDJt4B60hphgWv3RxfD9f5Ux4G6gjQPhfRuengpuVlPpys2q
	rg9yMcAZlxUeX4Brs0
X-Received: by 2002:a05:6000:2997:10b0:4a4:d03b:ef34 with SMTP id
 ffacd0b85a97d-4abb0e46a3bmr60217794f8f.17.1796183479523; Tue, 01 Dec 2026
 19:51:19 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 22:51:19 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 03:40:55 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 1 Dec 2026 22:15:02 -0500
From: Poil Zero <poilandgginchi@gmail.com>
Date: Tue, 1 Dec 2026 22:51:19 -0500
X-Gm-Features: Aa3M54pdN-eupNS4It8n5iKA7iHpfXzVchVyZDT3ZjYi2HKqDKY9XLcYygQwSo4
Message-ID: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
Subject: [PATCH] cpufreq: rcpufreq_dt: implement software boost support
To: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
 drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
 rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b..e0e1814 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
 impl cpufreq::Driver for CPUFreqDTDriver {
     const NAME: &'static CStr = c"cpufreq-dt";
     const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
cpufreq::flags::IS_COOLING_DEV;
-    const BOOST_ENABLED: bool = true;
+    // Keep the initial driver level boost state disabled and let the
userspace enable it if
+    // required, like the C driver does.
+    const BOOST_ENABLED: bool = false;

     type PData = Arc<CPUFreqDTDevice>;

@@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
         policy.generic_get()
     }

-    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
-        Ok(())
+    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
+        policy.set_boost_sw(state)
     }

     fn register_em(policy: &mut cpufreq::Policy) {
diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f316711..ad01387 100644
--- a/rust/kernel/cpufreq.rs
+++ b/rust/kernel/cpufreq.rs
@@ -544,6 +544,16 @@ impl Policy {
         Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
     }

+    /// Provides a wrapper to the generic software boost routine.
+    ///
+    /// This recomputes the policy's `cpuinfo` limits from its
frequency table, taking the
+    /// current driver and per-policy boost state into account.
+    #[inline]
+    pub fn set_boost_sw(&mut self, state: i32) -> Result {
+        // SAFETY: By the type invariant, the pointer stored in
`self` is valid.
+        to_result(unsafe {
bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
+    }
+
     /// Provides a wrapper to the register with energy model using
the OPP core.
     #[cfg(CONFIG_PM_OPP)]
     #[inline]
@@ -741,7 +751,10 @@ pub trait Driver {
     /// Driver's flags.
     const FLAGS: u16;

-    /// Boost support.
+    /// Initial state of the driver level boost support.
+    ///
+    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
itself is advertised to the
+    /// core by implementing [`Driver::set_boost`].
     const BOOST_ENABLED: bool;

     /// Policy specific data.
-- 
2.43.0
