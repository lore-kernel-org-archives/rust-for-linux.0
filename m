Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197233;
	b=byw2G2RJIwEiX+1OAQ9GtghILmWh7CiPCfDjOFrVav1q7vmpM1cyfqPw0nFRS3+vR6zG
	 1lmwJW4sItq9fvzjjozkZdNNsYwJ/lqS4jAc4idMbMb4uZwp70B7FQ9qaj/BNHONjkqk2
	 wVcR6Xxt5Tu34icSRHeOAuoX5LtaSj2bExR/g8emBuDnj0GlF7nvcAKcdD9s2CUxRrtnt
	 wsoDY50n3Ufp3PPPITWvGempdlwUorOJV/At0SNCd5tGF5B2LXdp3K8RiffWeMHhwzMKn
	 zi6Wje3wj2hHbtpvztEnjlXrXvCwkk01YNy9eZKDR1Is+mGU+/A8xEnK9ctzKzQ+2qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
	b=kNxz3P2w3ry/xtDlvf9ePFYQjOW07w6+qCFDvlwD7B8pyPTWNJjkIhS+ZuRGf95WmnpT
	 E1XIS9qWSVngWbAHHsb03GuXXcSu+eNdEbyZEd5dHPRKvZZR5DdQx/Oofxe/GGhexy7MC
	 tLagQY95wP5BuDm9Qw+IcZscZivfEMjBqXOBx1SsJ9t3T4DgCXaNJipJUJ/pq0LpLttXT
	 RSlYP3MYBUM9nAcRVS6t6ITsJINo4GRmcWtZDxvZqIwy++arhMELPne0ti1Lzve+Ow37k
	 gO2yh4Ue460EnfyuyT5v+8leia0Y9QvcrZ1V3RnPAheEKAM6tK5sUtDWReRCdhiXeIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgBFvKNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92ED606A323
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92ED606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgBFvKNt
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so12083223f8f.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:40:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197231; cv=none;
        d=google.com; s=arc-20260327;
        b=sQnAddIh8LaPf7YhY5kMMMpII00272OgyEK1zl6KRrCHpnZnEz7GrHe1DLvHTeVcek
         YIKmmAoGxhyqC8lO9bAvxeuHnpezKHdp7338FSNnPfJVArFY4irkUqfSSxJ6t2jFJgtW
         +l3s7CFfJtYujMK6Rsd4O3P9NdJ3HTRLxms2Cq6TKhzfveOHSkZ+Om5X+Rzefun6Dk6j
         6pEnn2RDKBR+qkC4JTVdeWBZdwkB4GqF8htGcw5iOq1DIRJy522EabjUL2ShetL+ZRO6
         At4tS9RleJE2Zhzj4qDwo92NlFdVLU1zWvwKTZUhZUSboajiyOKjyUN0j+n31aMU9ve8
         tI/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        fh=QGbAqH4KWApGiQ0Yi4uivDAKPw1yWH2W2sv66Ri9W0g=;
        b=lNehDzZFKekUhN4nBGkZ8dbX9dIsEo/XjvZuDhrh/oIod+HSccbkkUKtHgCYiu4IcH
         Oq6iRDc74AQxJhZ2pr7NsH4f+HM9tx+i9tEN6uUgZj3VDJDllA6lTFEFUTbNhdGjCTYR
         YDgWjHbAWgLfBJCgdeOhoHKr0fs0/LwXh4uxUIvGT9rH71mSFQ9i94Wz1gUCk1zYFFGj
         DUmAGozoS0RHpjbWDqIL9fjkFo3ANIELMkutTmXJ/tYoQ9GrkEBzJ0E7AkksfLbkSdqv
         XCg+NzXy+uWQtyBr6rU4z9/eidJjcSDjfO/pHuqZr9M5sodagap65NUDTqFxjkE7enA9
         r22w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197231; x=1796802031; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=zgBFvKNte1G8N4k+qdZ8Qm+7ajqrTU6o7ZYcI7fuAJt90pZ0WD6gNS9BcgffCl6/s4
         ieQLYK4DpD9plKsPUwsIpNXrmvtCG0ZQw7WFuXizHE8FwjGXMSTo/erj4DsaecduLM2R
         woUPDdw+dlS6m5MZ9gaUrqKSgl2SblxpliyMHYRhvkcUX8o+bMDxCVNvf95WXJ0w/eCk
         9TKi/WHP6YkPwa3zdlMEyMF2GRgraeRbtbY06B7h/D17TwgSGdNMlrDLVog02WxE/GzY
         cpD6wIAOIWav0j0elnC0HA66oAkfhKtOBy/59ky0kP+W9Pd/6zXC5dn8DwrhXMVT9O8E
         eqCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197231; x=1796802031;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=AfXx2tweXBB8ySmSXhCqfANZfHyrmxezBjPPAcODWTUN06HvPLz1/loLyzri+gUkyj
         zuqStvIlowomlJvgAPtIOcoWJrh4UuerSp6Z8Vn/5wrXiPEpBB7Iqwx/3fynOFCzlO9G
         XIeJ59vCLRrNYAsAOifoY+fra0lgt9ZiDnKvOj2G0lhGSS94A2B0Q40rPtxhUnIk82lj
         sSXk/ejZrIAVpnXh+vUG/4YVCKtY06AmHknOs73hbHumUf+BtxS0MKR2WuLFSbxRiDhM
         oBE/dglkLOH3Si1SdTNqqApsrpXxSz46tkNwlk8/IPUoxig1ZUv38IqrgZHY6P7NjbMq
         T1vg==
X-Forwarded-Encrypted: i=1; AL+hErG49HIuftyiHl44r57LRMHSKcEBp7oht3QAUjq9AGEd5yuN/HEExi8fdG8YBSAVu/HEST5dIbB/byAlq/5xMw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kslJNU7ZNhxA3FvPhuM+vRXW/+cSVTX+94auZFnYFoBjeWqL+
	xVdmpXUeKow2FwUGk1NweeYvz0Vf3PR6RSksKmPt+bQJAA9IvF6mG+q4bKdDRrAKUHBRdZl1j+A
	lkJpbYMF4bkBltt4GBbSnycqimc65dqo=
X-Gm-Gg: AZFdTZdCmLP/e/OzFUkjLak6ad0lu2mNh34SoSsCAXZoiqrUX6yP6BA72f5Eol79xuI
	XZc6rzXcmKCYcsH8aNgUuCkM2OHy7XnPIWEr2/xrAPddJ8wfidYpXHKlT5Phfpg8jxAcPt2EU4a
	ePvVWiOxSvw+XcRy+HdSY79XSySO6QeP5kwXvP/1v+zBOBmHwbp3O2hSqd9B1cLTf6TAdI1no4/
	+s5SZEToj+E4j3QzSTDQ7KAS/tb62vgBtRAPQ670H/Dwgyd83jBJMFtCEGrxhNBm+0SKpkZ8Qmr
	on8VE5We8mzgLdWc1JBJXDwmQKVvVhpeL8EmvUZnIzEnuzk+TKXBSnnlcU67Sxg0w9e1Sp7WNx/
	OR80H+YFb8zlMIQaVojDl9Qwah7PCM/r6xB+MmuF9CASZpeeYMjK2fLIQ38D7aHy4LeZDUrBY
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id
 ffacd0b85a97d-4abb3678d71mr71525120f8f.33.1796197230872; Tue, 01 Dec 2026
 23:40:30 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:40:29 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 07:40:01 +0000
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
 Wed, 2 Dec 2026 07:39:45 +0000
From: Poil Zero <poilandgginchi@gmail.com>
In-Reply-To: <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
References: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
 <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 02:40:29 -0500
X-Gm-Features: Aa3M54rtzsMcUMKSyrS2iDlVDiYTl1EN-jv4xvGE6HMsS7sagVx26fG5kQLeswA
Message-ID: <CAGdLfDdDGBMmdO_6oObHms7iJ5dcQ0RhDGmN04y_0y_9AkD_rQ@mail.gmail.com>
Subject: [PATCH v2] cpufreq: rcpufreq_dt: implement software boost support
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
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
