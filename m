Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220941;
	b=JmMs9cdYCJ8igcSXWGSNjO5Hn0IOqBrG4nbTTuRKEwwcAK+foKwOurKrfeLLR/+/t7Dk
	 gDQ8hopLqICHtE+yC3vb7PStr5zjdYmpp6S/vNDtQ7VNuo7lW2bYdz9OexNXGhqEju8aa
	 VIUG+KnFsIOZyXoY+ecdH45SHS1Z36ZPCdKM7v+oTq4Jc02lWnkbHfX5fVZ13oFqimQhM
	 U0aX65OpHg3s3fnrAU9wdoayhDVrNlGB6PM96zZWUJMik90PrFDBVsSwFql3UGBWdksTD
	 cUqxVmsdC8B9IsHbPlz6GVsKubh+alXNMf2zUFcsmyELevhwvSAAXtY6rBMqd1zcjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
	b=it4dpN/PtcT9UI+sM8DJvyvlZlxUuTAspuTeLcxwa2ejEJLwnhAdlFbXSDyA9U+oiqRu
	 NzpHuQvt8KU6uJjBtgz9iHyBGVO/BuBRShI2IM8rIRa+fDeqMxYElAzCGX8j3DOHBKwUL
	 j6L0LxndZQKyn8+6K0oaPEkKHeJPMlzD9dlb8TSAeHzo2uoXo6sKwXfrTgfZZpNqI+M4O
	 lmGj4JI9kN1mQJ8T7OvwgjNUR3jJS4qKMSFBz09/uQJv6WTSDuuQSviBriG06FYXv26/J
	 pNxKVpYkC9X8Ai1Kv0sEG8n41XHOhK6jRMnhcKQIG3oVU0byLYLdQSUJR5qhOFwIb/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=LxN5JGyi;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71AE606A33F
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 04:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71AE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=LxN5JGyi
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so6764715eec.0
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 20:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1797220940; x=1797825740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
        b=LxN5JGyiPvmLf3jOBc91kaUEguRxqgF61wRoU9SLplXAPF/TX+VVcgUIe33avM8I6I
         SeeXWHE3p4Ktf5xNqA51WXfk9MdzXZlnKyhRtyr3jtIXoMULMKfN2F2qdf6e9rSUFqp6
         PU8RdTlyAVEBQmvj6SJBFH9WWHbXaqBBtOpx5tKwetfs/nLLc361YJlxAA9Ns5dH2wr8
         XP1HyHOyGEVCl9Qk5KImbpHqb1x39xwV8KFhf33BcEgAk9L99iUCWTDV1wuORWmXpXGf
         pkOWHuryz3Ee+rdjKFfACk99w+Xixm8pT3fE20DJiwXllHPT0AOXi3/E6wo4M5MVkoyr
         K++w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220940; x=1797825740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
        b=QFuq1xTDcSvZMh2KzruiGw/AO1nhygzyGEQ2qmcVbNFniKWVjpfFd4GTH5/fM07DEA
         bgEF2m37KJtjFx5MgEZpvBVOnM+A1dAvd37SCUqZdt4/qF8lJzciEsr1LKytppO0RsVW
         ZD5rF/HruIoPqsd0wlfmFyp0ed9U7YwBrAS8tRP1+XxwHOubC25RZmd4vzxLBMoRvmpV
         DOIJIVS9KgITi6/99EX2qvQf9OZd8K/Hhj4E2U2XmKtLU+OdtrkE98wrT/GC7G5TrOOq
         PLxNTsaPicukTs+C8OaZDmAjmv3M07LlIQDfQv+MtwO+5B/e6k1d5jgR9NhLvAaDLOp0
         WqeQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ35Gge4xG9b2T/PeNmLUeKtOTQTjoOCb/yZLIWDPd+wwVDBOodYahYAUGjB3ast3O03KCDEdBf1sOG9XsQw==@vger.kernel.org
X-Gm-Message-State: APuU4Z93U7t8MxDN90wVmRtvkeV1ieDIi+A1fMTCFWjeN3JBEZNE/606
	BjcmgSsZDNEZrkKqX/yL93dprJwKtpt9rDiHmzrW+yYf5VqY+ofrIW+4lgdOoZTwTQk=
X-Gm-Gg: AZFdTZe3Uqz6ntqBJsPuzXDibIrb3pDbVlOiutt53mblMQX4i7fdnc2w6mZSr7mBoEk
	hlDvtZHLiNDnU/sqwkWUHyAB5pL3ubpvbRbFIE8tIIzO0enkIw7jVfRWhgjo2K/mmQIaB36jvWJ
	bVCsgAxOMj1SG9bYY5oqMmjtZS6QQH5sxA9nBV75OCnc3YDbdh5sj9Pb38A3W97XmtkQoF4d76A
	hkJw6mG7vV/R3TgGFRlgDrGNoRh58rgHyn/txjf4oNtTAaLAOTbnIAIQ5WsOuk98cY3Xb3cZL0K
	Kxn+8UYplHcyZnQQ57Fq6homNuJleuW1pRyMby9OZVBrhET/r52WIZYjVvwECpPJyKSGIUomJ1v
	rOQuxT0Fj3swuf4CCxykJxW84PsAfJavinDWZSFq2Ov94WZPpn/x7joYQwslPvrIDHg0Na6bXwa
	g1SOeQpN+oqhYWN0riKNwdLW7eMGYE7NJu3JFusWzZT7Xh656dQPPyTOW0eWorZ+1gshu2tFbkh
	oWbKj2nhgdqnkUhWX5eLolpSHKstZLW5v/LZ29Hfq76oq3swXGlmpaEE09Bi75Hcvj6q/azlOUx
	X7wDuJ4XBxxDxuIZxnJFRttRLHTtVSQiMvorMx1RfrV02/UV+Dq3E6Kb7H/vHFSOi8i/
X-Received: by 2002:a05:7300:6da1:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389fc9a2c7amr6647989eec.41.1797220939837;
        Sun, 13 Dec 2026 20:02:19 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm21906274eec.24.2026.12.13.20.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:02:19 -0800 (PST)
From: Priya Bala Govindasamy <pgovind2@uci.edu>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	nm@ti.com,
	sboyd@kernel.org,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	ardalan@uci.edu,
	zhiyunq@cs.ucr.edu,
	dzueck@uci.edu,
	pgovind2@uci.edu
Subject: [PATCH v4 2/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Mon, 14 Dec 2026 04:02:16 +0000
Message-Id: <20261214040216.288458-3-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214040216.288458-1-pgovind2@uci.edu>
References: <20261214040216.288458-1-pgovind2@uci.edu>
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

`Driver::PData` is required to implement `ForeignOwnable`, but
currently is not required to implement `Send` and `Sync`. Driver
callbacks can obtain shared references to `PData` via Policy::data()
and these callbacks could occur concurrently on different threads.
Additionally, `PData` can be moved across threads through `init_callback`
and `exit_callback` which transfer ownership to and from the C cpufreq
core. Therefore, `PData`, a type which may not implement `Send` or `Sync`,
could be accessed from different threads.

This is a soundness issue and no known failure is currently
triggered by any in-tree users.

Fix this by requiring that `Driver::PData` implement `Send` and `Sync`.
Additionally, implement `Send` and `Sync` for `FreqTable` so that
the `PData` used in rcpufreq_dt can also be `Send` and `Sync`.

Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
 rust/kernel/cpufreq.rs | 10 +++++++---
 rust/kernel/opp.rs     |  9 +++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f31671129c98..2a65dafc5f23 100644
--- a/rust/kernel/cpufreq.rs
+++ b/rust/kernel/cpufreq.rs
@@ -746,9 +746,13 @@ pub trait Driver {
 
     /// Policy specific data.
     ///
-    /// Require that `PData` implements `ForeignOwnable`. We guarantee to never move the underlying
-    /// wrapped data structure.
-    type PData: ForeignOwnable;
+    /// Require that `PData` implements `ForeignOwnable` so that ownership can be transferred
+    /// to the C `cpufreq_policy`.
+    /// Require that `PData` implements `Send` and `Sync` because `PData` may be accessed
+    /// from multiple threads concurrently.
+    /// We guarantee to never move the underlying wrapped data structure while it is owned
+    /// by the C `cpufreq_policy`.
+    type PData: ForeignOwnable + Send + Sync;
 
     /// Driver's `init` callback.
     fn init(policy: &mut Policy) -> Result<Self::PData>;
diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 62e44676125d..5d35a3433d1a 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -35,6 +35,15 @@ pub struct FreqTable {
         ptr: *mut bindings::cpufreq_frequency_table,
     }
 
+    // SAFETY: `FreqTable` owns the allocation referenced by `ptr`. The allocation
+    // may be freed from any thread.
+    // `dev` is an `ARef<Device>`, which is `Send`.
+    unsafe impl Send for FreqTable {}
+
+    // SAFETY: The allocation referenced by `ptr` remains alive while `FreqTable` is borrowed.
+    // `dev` is `Sync`. Safe access to shared references of `FreqTable` does not permit writes.
+    unsafe impl Sync for FreqTable {}
+
     impl FreqTable {
         /// Creates a new instance of [`FreqTable`] from [`Table`].
         pub(crate) fn new(table: &Table) -> Result<Self> {
-- 
2.34.1

