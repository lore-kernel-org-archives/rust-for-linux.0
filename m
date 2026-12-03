Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268245;
	b=g18CHqJbvnidp2tMnakv2tq6in+6Uk19iaSpfIINFXU0ZgUIvuiJmtUaLuiUK+NzpdTv
	 0SNRBOvSESjAgI8zCKRH6Zj7Uqkw8+Q00wyU+9u5mCVFIqfqa8RTi15t9bsKCHYElav0G
	 Rsik24qeXDTwHA7VHp9rwiqIqKg9fcv5RaLCgcPqUN0I8902UbSPLGk10AVkchinUvgYg
	 SlBxQWlcKaiahDR4lCnvdI2AC5y1S1LCfmzlPCR3h346GWRdDiOuJZGdHmQ7xHBS3ZSQU
	 Hnhisth5nzXCcvvyiiOduXIJ/HtYZ6CE1xORJF54Vc19J7tveaYysbKOLYWJ4MDr5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Uvz/MKerxiDKuvBadCqIYTXPHQACUCD5yfBh0U4FbE=;
	b=4rtoovUl2g5oQluP3LvnlerGYLZadTeX0Wm1FFLPstVFr3WY1HXfZYBRraWDGQjaEG2F
	 02JJaMmdnOY14JMsDU0ZDASGg8RtyPoEn52B6JKEjpwxpMe1i12MO+xHO+fkJjlWC8yAN
	 e2ncopglG/SJvpmyyZJ3HFmJdvv+hw5xiuR5QPmTqty7/eEOvWxNvwKLv8Mhje9OUm2zK
	 MGKEM8wXQ6eQ2/3pQwfIc+B6/nBq+QmqnSmbVIEEFyp55SEHBPLZqmj3iWjQvmy1f/dlZ
	 U7A+K2sYJIfOEe2L4mAOS31DDQPEmxoJWy5IBErsTHjWUXD5rdqHdHhYaEAyLPCFu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BujF0uo4;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0350C606A322
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 03:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0350C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BujF0uo4
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso6037251a91.1
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 19:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796268243; x=1796873043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Uvz/MKerxiDKuvBadCqIYTXPHQACUCD5yfBh0U4FbE=;
        b=BujF0uo4hjG/vlyH6l+PNatlufwORdXKj3ZAg9HX+seRd3vGg7rMAYFrmPyfoJItp4
         qIpCGt68Mx/IpqPQNKhuV1l6ZQpsi1WQqp1Cmp6029jif8EWNX3i5wm5HD2sgl1ntrQ7
         jePEC/IjjZoTemCIWP3N/a67jARbDtSeTF+EDWbaI9lKYwu23RBCQH7TuQqev6xPguZI
         LzOzFQ8B9kBVWHWWvwb5KmAq87GZSoUEdpIQ7dHqAp7F9vyK5QSVzpm+LuOqimrEwpD5
         kgVoTLLNH+RuhNih8A8/1eND56F9cwzYhPoJye3p+bNADY99jFOUb2/dldYKV7lHQrP2
         L1UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268243; x=1796873043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uvz/MKerxiDKuvBadCqIYTXPHQACUCD5yfBh0U4FbE=;
        b=UmpS7+GPJI0ByWBh5ZG7zTajb167IqGoY1PfJ+2s6LR1TFZ51dNL2XACQHynmxAFz8
         cgS+dV9IcX8VrVcBDPLteXxlTbXa3jk65x30JCef8thZumlFQwH/uc86IXz9XQlNj1gl
         xLYhmSX9oXoLBTyUN3543TAmQU82fylQqIsxnh1crbWDKiSJPMqO2lCTfkG97S0M5aPi
         vK3RhiAdFTCNFptaJ1GtUuvV7M8wmRnqCM3hk1aBM7ytRo3S9BbBX8lLt7EkQqQ57Lli
         Ap9cppbLUTXcvdgpsri6gUvZSbnimeXbbJnKkbzRIQ5nSpxQL2G0zjwcn9HOL8ZdOGWy
         uJgw==
X-Forwarded-Encrypted: i=1; AL+hErFV4BMWBsQufI0uZWC7BH1WZBySZWctFgrjpDwNzdoLUmAMcDTHPOdGe4SwmS8VC3hCki1n7NmVh9cbpr070g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VBXsiJ8lzz7sd80ojv4JyTrgqCDNm3XZgZ6gzLN0MIHEtkVkd
	20AvRfI5YBQsV2Ouyyid+mVuyQrl4TYQ7n6VcgpBKzZ3kd3zkfF963r3
X-Gm-Gg: AZFdTZd6xj9k1XBjSlp0wD2yVxe2hItx5vqSLv9Yt0NklU/pAhsOsVu+xlA4PL/LQVZ
	bcaTYQbGBlv7K+hyNqaUYFl2P/88VipvVDYoauln2uBq6NwKlHKjNoe3Uxi1H6M6F5wtwv57g3N
	WtHnsMy5Xay5YcfDyPOvsEfFyCAvq3KvhXumYbscRRIJPaiHZ4JuWCYOPeGnTc7BrH8l0cK0/Sg
	EdEplfDsF9fSRgV4JmEyqfovf6kyBE3v/5xJSLRjShvhWndihz1oPdRO8ovUfQHcQZNuh7lTih0
	i6vojCHp+EXXE30ca8tHczC0nEHLnoh+uE3gBchzcRoosGvZmhHJRg/nv4RyjoY6FssOjps1sLc
	ks/7Jw6Pq/CfuugV3SZmIBo+au/gOYmV6y9EiTp4U0COZYFIHlWPWq8rgA01wKTZopVPMQHZ2I9
	69e/cIk+xnSJAdvudpJNg4OCoHQDIO6NgYRk9nQlSvEEMG/qFfilZ52keUwRgQFSfnDWF/vuzxv
	Wo/I+Nwgj7Xtn/spzL8fT6Tq0T7XWYiqCYm9qq/QDm+eSO7gOJFXEGfzsbMH1rOPt1vV+Qao8An
	RpXAruu6q3N7OXdN8JG/KxOpQXLWsxSvV9lCDPZdXS3xbfJeskV+DJbTDnWXFUaLjC+kKesimdh
	jGnUIih5EZcmULzvZ6DKfk5jzbitj6Pr3d6MPEv1ppumn8g==
X-Received: by 2002:a17:90b:4f8f:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b4f2607685mr26593821a91.64.1796268243159;
        Wed, 02 Dec 2026 19:24:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65000sm1935290a91.11.2026.12.02.19.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:24:02 -0800 (PST)
From: Poil Zero <poilandgginchi@gmail.com>
To: Viresh Kumar <viresh.kumar@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Subject: [PATCH v3] cpufreq: rcpufreq_dt: implement software boost support
Date: Thu,  3 Dec 2026 11:23:51 +0800
Message-ID: <20261203032351.1043233-1-poilandgginchi@gmail.com>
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
Content-Transfer-Encoding: 8bit

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v3:
- Resend with git send-email. The patch is unchanged from v2.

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
     const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK | cpufreq::flags::IS_COOLING_DEV;
-    const BOOST_ENABLED: bool = true;
+    // Keep the initial driver level boost state disabled and let the userspace enable it if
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
+    /// This recomputes the policy's `cpuinfo` limits from its frequency table, taking the
+    /// current driver and per-policy boost state into account.
+    #[inline]
+    pub fn set_boost_sw(&mut self, state: i32) -> Result {
+        // SAFETY: By the type invariant, the pointer stored in `self` is valid.
+        to_result(unsafe { bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
+    }
+
     /// Provides a wrapper to the register with energy model using the OPP core.
     #[cfg(CONFIG_PM_OPP)]
     #[inline]
@@ -741,7 +751,10 @@ pub trait Driver {
     /// Driver's flags.
     const FLAGS: u16;
 
-    /// Boost support.
+    /// Initial state of the driver level boost support.
+    ///
+    /// This maps to `cpufreq_driver.boost_enabled`. Boost support itself is advertised to the
+    /// core by implementing [`Driver::set_boost`].
     const BOOST_ENABLED: bool;
 
     /// Policy specific data.
-- 
2.43.0

