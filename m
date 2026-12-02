Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196557;
	b=bZnDKNZidWXCyNdo/ASftprW4ZoQAW3APiO2DaHNr2bKa5MCrvZ+QShQGeHpQ1OXXQXQ
	 jsCWza2kU7GhRWQIzTURzOX8b5wv2stHZSZMnaZsyxU1BNoKhCk7QRMaojqD/uwBnz9Ii
	 TsDNP3yV45vKFexi0qSbtlLFNET5Tt3ycKj80/wtgR7stTGzNPFGUJOBTmMjUmhHhHETN
	 spVF5uToIcNiVUX4XsPdx3oWeUFIxA6GGZ+XipzNbi8v7Okf4V4FsGjIy3OkMgdY72vdA
	 K6At3jUq84FOznge2Yyw3yYz5m+FOytsqL1AE0sk3t2RpGVOt9gdSYkdYZg8yYzgAdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
	b=2XwqcL1N3DZsCIgD0Wa1p+e1cgtl64axdWbYiqnfvmqSfeaACy7EZo/MfJ3tDv0Rc0fv
	 GEiOu2D40WDCncXyF3FE/dbqG0Fwuk3R9UyTJH+yrnJaiXZvAGLU4eT14bqmVQWjLlhcB
	 iz4yL2+Nl0wrFk6P2ket/VK6EbHMACw0E6CLQrStNUrzakFKmwi3ToM1ijPUv338cVOc7
	 fyOGQY88pa8BmsIhrKCDw2FWOg4BhldEdMzotMvetKTFwT1l0WMrOuUa379/DUwoPSYPY
	 RWjlrJEyJBOiszNODEkRTvKIDMmBSq5oJ7iGWF+FO/RjLkhOC20QXRXa6Pz0rqp2Pmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYzFR14f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572BE606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYzFR14f
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8051944f8f.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796196556; cv=none;
        d=google.com; s=arc-20260327;
        b=nLuFFKGx0d0GxSMZ1g5y+cPHhlAIz3MogxbLUjJKT5k0NQBiGgfbGIgOC5ouAE106k
         tltXratNs6GOygo8mK3hC3OvsSBhE4r315QoyVtkOK4DuEUlsY6+6I61omNxwfRWDsDg
         Zc0q9nRk71pPCIDpyhExVZwwDfVwbIAoizZlQja5JQANR0uJvEOj4sb0dirq43JLczmg
         K8BDziL8UHDYfxnG53BE0MoRGf2jIq5OhclFVUL9+UKZKOGOkQLGVC6EdEMh6yUWSCm7
         +M/CPRHUdEHn26SE+0cMIzTALcnUL+ucrZZ7sdU3Sh3qrYOq98LgW4632kZmpBbG4Dt9
         Rzdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        fh=QDVHkmb9avv4JuRNnrnqBzZP58hrMAP/AwfFS20413w=;
        b=qRm9t0irvBmNJnLD2kWMsS69tci9E9jdk0/AyfA31/M2B4DFy9Z3WO/rOA5ZLte5HR
         3eFjpWhkQHAMDA3EeFk3SC4ZvG1iKgJxcErY3L4RNC/FFoPr2G8ARIW8LQEXYwW1pxjq
         vsECm7CCkqcS0aY4Yc6law9oeClrezDraR4myh4j8sRWr030zfHmknvVOKecsb6rDGk8
         nwwuB/fwh9kNy39mcHdKTtPd/nOpLmFKQQbDE99kHdixKwCSJqK1P/MYsOqj2sTgAHHB
         O+q4u7F+qeQuLT4u5Qjj9uS4harvdhPwn86yvR8VlNvCp19anuw3M3+sriSoeChSFAYe
         GwTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196556; x=1796801356; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=eYzFR14fK7Xw4sfIqUwQ5j1/pWihmf9FQSsYncFnUtBAOw7KgDo/GOXfo9LMSBJppf
         sDKCLXWB8YMj/vDPE8F86kWbKsPF1f+whK/HesYuAaJXA2o1pUPnCExBoVROu79wUgMF
         T4Ys/rG0SyeCEwvR2kQ1qYygNyP+3lkZt7QWAKRPLH/zfkuZeOHk5jOPuVgXhV1Ii7RV
         T7Qsd0HdHARfboN+BQSxXdXT7LvjjdgyLli2wrpTBiCbPwReNgWkCaQC7NlXPPqAdte9
         47oGEh5IgYGg6XAhWUdJyNMWweW/SknM8wqPLcUBGVEKRlnxfAodkjrPgrm4EBjmemtq
         5cig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196556; x=1796801356;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=Wi037aKAaWKldGKcCxsdS/ESByE3O3yd2JbHAe/GU6zA/k9fO1UlAhrv6HIMDVWUSj
         peW6R962hTXaWklyJIBzhlknrz5LRSWnUes5ViYILO1ZoVBceMuzGPZdEt9QRYosuNGg
         +weMQlDUpGbOlRA4V/+c8t8jy4vUrjr2DjkCNHzG+h71mDa7HcI6Vba1vdozNbPYPqHO
         VW2Zuy0Pjx0E8jjLHkG0Uh1f9YMMJveZeSLsIpn8NyHLC6bIXCL36TCOJoyOqplFf9sg
         033XqHwv9nVd5+Roy69hzlle1LWwT2lKMWkQYPuFoAS6zPna8N/VUu77jLNePuoUqXxZ
         Vapg==
X-Forwarded-Encrypted: i=1; AL+hErHstuJz2lYExJDBvZ/M81314JUTHTkdSyrOlrvSxXa+zuLKp0ysJyqaDXbEYnvUI0o6t8i4V0hgvGLaDs0t9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ir2EZEj+Eeg2jgfcBoZF0iy0NoOe9ZXZRn8KWvZbJTwwrF62V
	Sc5mDgEo6r74ZC6Gxr64p6/LTtVnIxD+3kdHHAAKrN+Vqx0zm9lII45PuGVUqU1EAER38RNqljX
	QpAglrA8WsaafIHGqhGMCBa1oxBwbTgA=
X-Gm-Gg: AZFdTZcB2hYtxMNhnAjR02+idzeeLUI+WeJwOgPSQHr/MNUssSgasSuDuCQM0O3VmPB
	5/+/YNKdEN3q0CU9FYfuGX3JZLZ8BMFQiMbq1ZteB4LXzTwtJ/BcL2GgqP+uVT04r58QczKMdJn
	3AwfKTZe2n9D/nLuKv+ZaaO/IjI2M9e2pu5SKZTFT4egfBSZMG6gJbTsEbobJw/5SGZ9PEvhJLi
	4KOGcGzvJttcT0ih64uAxSjReWvtfNQC0kDpdWHr69DmZxtEhVXDnCEmdnxyzAh6bUlp1njfrk5
	dpwdOnFpBQysj44iQUkoUDj3+Ga9sAISka8E4oNcCgzmlBOWHEQXT9PDlnZfZi0O/uQO3jVnVO4
	OEMEuuPCv8cDNgKhjOyLRBIQMTqL4giWojwVBHqub55WJf71sVX6UnpOUdRgAuIB1wEQj0m4=
X-Received: by 2002:a05:6000:61d:b0:4bf:6241:aac2 with SMTP id
 ffacd0b85a97d-4bf6241ad61mr35061923f8f.33.1796196555551; Tue, 01 Dec 2026
 23:29:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:29:14 -0500
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Poil Zero <poilandgginchi@gmail.com>
Date: Wed, 2 Dec 2026 02:29:14 -0500
X-Gm-Features: Aa3M54ozDsHnjgm9Hc5T1XciPip-uHonBn3tuw-0b64ypAincLMgeo8J7ntfHQs
Message-ID: <CAGdLfDfUTJSAgto=vyRONaF-pUxa_axi5ymo5SL8yxSSTiRRfw@mail.gmail.com>
Subject: [PATCH v2] cpufreq: rcpufreq_dt: implement software boost support
To: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v2:
- Resend to fix line wrapping in v1. No code changes.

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
