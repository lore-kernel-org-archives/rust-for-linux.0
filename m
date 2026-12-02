Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171332;
	b=qwKAObJObA5ZYCLh87a07jI4b7sq7awaRB5X7ln8TATBqUNkDI8bHuc3SFakGepQjBOU
	 //imVbyocaIrvXcnt2TpLgusZubsdZVatw5i2c1HBNxEQsfRugAHxHSA1HYOp9EuSBmop
	 i/TZFE4OyAX8M28dnTtzLDJH3Ty3I0gwSvq7ah8tEDd64zY4pE5ixp6nTXDOr5O3eW0+o
	 5XxtCyIckdVKMUtUvuHTiNsKLXw44NMbSwfUTqv6bA4k1N/Zo5MHJxeru7Y35YVUjwCiy
	 fQBCbnAewzUaRYJ0RicSsP2Qa9gpZBlxN2xpQejzJ6Ut/2dAoLOQcAPfPugnMTlZrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0QYXVES11sJ1g1ZbeiMrd5SkAktiIviDHV7+oerS/hc=;
	b=MgSOKrOa1zikM5eofpuuHn1joTBp78eMRP+I5AwML/XxFq9L0BgM3BXgLbsJtZHVhseo
	 RUgEkrVJL8Pe99SdspHJWBYdjgP8+RljYQwlYkwPlwJsfg5k9Wuvg8pt7u+lM7ehg3fEi
	 uUXOjwebvpYPkpshoKecbBNDwbt8cQkE0/xqwnowYzVf1u4Kkj8n5zOOi01nJYkjbLMCM
	 7fYGbv38mH0IKIlO/Z1BzJ62i0Ism1EIwna1gEPnEfyn6Qshbxr+tkIEz+CNlYbIqyTx6
	 wySjIMXfyP9wv9ez7MeC9XBmHpthZWcg9LX3RpTkMXpzIRNro97ooY6EXv5jLXFwEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=WR6U2Pld;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFF8606A327
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 00:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=WR6U2Pld
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso3744111c88.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 16:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796171330; x=1796776130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QYXVES11sJ1g1ZbeiMrd5SkAktiIviDHV7+oerS/hc=;
        b=WR6U2Pldnf2N5lQ8sTaeABoKX3KyMJcZd8fnymgjGFPLzD2PK45nnm8EqQfOf74Cv2
         HUZTqbLMTjxcGaYKnIjR2g4nZlg44lkmKd5EIz9I5oPDZWBHUi44kKvTXbeJy53pK0r4
         tUMAgYKXpmT/5W+72exhieQA5hMBxadvnNCz8/EP+jLMD/WeGcqHBJZ4A1mJEvzK+Il8
         qgft13IM44RBX4kjtkrn0cNdVxLG8ZMI0Kx+jjQdrd2PDXWDsTs3uhQZz45Gjdv/Gz/4
         YdDGWI0Sh746h4646+1A+AlBgTUIu7CZuW+wmTh+4KA0Ho7cGfr0bq4YhjkRfqrIJx4V
         5dUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171330; x=1796776130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0QYXVES11sJ1g1ZbeiMrd5SkAktiIviDHV7+oerS/hc=;
        b=228KWoqHW9egzODrff67NLPKemS3nSDgwGcXTJ4Gnisnlx6ZavGHOuwZFwalHCXNYO
         tlvh7PdV4yH2pjN29Ykj/YmapIrSgAL+FwwtPKcQRxnXrgkMloWtsdUk8jNSOnQcSfgc
         gqOwnK6kP8FLrGFl1ql7KFnyk+v8NRu8af0tVv9Hi+jbdYeXFLuT0hj4DnVSzvfJKdLp
         wP64pQbl54COW3tZUyPsyGT/5Z1bXBHoFAH3YLQQf0UclXVAYWBo0Dhlcp+JHJHq3J0G
         cy9J8PH7rHZn8vOAPH5gR/rWiICn1azQ30/Op5GKQbZ6wLRg00ce1zu/JJZFGuScQBVN
         i0ng==
X-Forwarded-Encrypted: i=1; AL+hErHzWH0ZPHSZ2//IKJ7Yk14BVkgqsn1WbItT3+CQUgmwra7WALeGm4k8E/3367sHCdU5XaF881FrMkzRRRGBcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6Bk1Jx4uocni9yHPmM4V5QdUn3WfO6c25J4c0e2qoaRy20WGc
	QyrtvdJilmWjUZqv7htG0gElsLQnMN6zSlcZ5FWY2X3yIOgxHIOc08ZZJjfpRGqtdO4=
X-Gm-Gg: AZFdTZePGXJr0ddFQrNse7muK4kDKfWcdrn948JcsmMpMjrd4aLkn68+dzlFdtl9zfG
	o+q+zLtsO91Nrkz8GHqDdC7ClYWsakPgBgdM5DG7RNsJofcnm6EeQI0k3MWsPM5lCsF4zPUDYLU
	GrxhvpVpTXg8JRaMioG0eYDlaNiDBTIrd71mc3A1lcSMXXpeMSgetzOX9ao/veLTpCdxBiWa0ry
	HYDhrrSP7C2XlQEHdxmwVK0B9fkAigLDmbs0He/M/QX+NQIhkExePN9tXxPhfqJSPiU8QVAmzDQ
	9+CyGxsgnh3IOPeFSVy91lxIS3oQeoNaCOYgMFOANq0EloIAFUieDr5T9y//DFzkWnt62lytiCg
	K0jH6n5gSaZfYlwr6wkgmuuaE/OqfEEsb5ermuO1Y88hiAKGeo9HZaD53d3YcsKlJ7NwXc4UMK4
	jzGHuMNR4yoHH+H9Sl7S5N/aWimzxiQFzxi4ptNmlMW5X5wHfQOtKIs3tip+S1M8+VLXKb/k7sl
	OJ4GYEqoY6k0OZA5Mcf6H9kDW3u/nZNOezam6X2lROrZuSmJ+cC6/ZdTtNyF49qr4Xlc+NxlHpC
	gg/VeAsj5wa0vd2A7t2SK92u7k8WlPxeYIKoL7qFzovKHnS0EA8fpDCugqwfev39t7W0
X-Received: by 2002:a05:7022:3f07:b0:19a:8e3e:530e with SMTP id a92af1059eb24-1b5568650c0mr40884632c88.8.1796171330170;
        Tue, 01 Dec 2026 16:28:50 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm138884772c88.14.2026.12.01.16.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:28:49 -0800 (PST)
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
	sboyd@kernel.org
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	ardalan@uci.edu,
	zhiyunq@cs.ucr.edu,
	dzueck@uci.edu,
	pgovind2@uci.edu
Subject: [PATCH 1/1] rust: cpufreq: Add Send bound for Driver::PData
Date: Wed,  2 Dec 2026 00:28:48 +0000
Message-Id: <10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796073594.git.pgovind2@uci.edu>
References: <cover.1796073594.git.pgovind2@uci.edu>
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
currently is not required to implement `Send`. The init callback
transfers it to the C cpufreq policy, and the exit callback later
recovers it and passes it to `Driver::exit`. These callbacks may
be executed on different threads. Therefore, `PData`, a type which
may not implement `Send` could be accessed from a different thread.

This is a soundness issue and no known failure is currently
triggered by any in-tree users.

Fix this by requiring that `Driver::PData` implement `Send`. Additionally,
for rcpufreq_dt, remove the unused `CpumaskVar`, implement `Send` for
`FreqTable`, and use `KBox<CPUFreqDTDevice>` instead of
`Arc<CPUFreqDTDevice>` for its `Driver::PData` type. `Arc<T>` is `Send`
only if `T: Send + Sync` but `KBox` requires only `T: Send`.

Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
This issue was detected by FerroLens, an LLM-assisted analysis tool.

 drivers/cpufreq/rcpufreq_dt.rs |  7 ++-----
 rust/kernel/cpufreq.rs         | 10 +++++++---
 rust/kernel/opp.rs             |  5 +++++
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b7a1e7..ae36140bff15 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -19,7 +19,6 @@
     platform, //
     prelude::*,
     str::CString,
-    sync::Arc,
 };
 
 /// Finds exact supply name from the OF node.
@@ -45,7 +44,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
 struct CPUFreqDTDevice {
     opp_table: opp::Table,
     freq_table: opp::FreqTable,
-    _mask: CpumaskVar,
     _token: Option<opp::ConfigToken>,
     _clk: Clk,
 }
@@ -62,7 +60,7 @@ impl cpufreq::Driver for CPUFreqDTDriver {
     const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK | cpufreq::flags::IS_COOLING_DEV;
     const BOOST_ENABLED: bool = true;
 
-    type PData = Arc<CPUFreqDTDevice>;
+    type PData = KBox<CPUFreqDTDevice>;
 
     fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
         let cpu = policy.cpu();
@@ -142,11 +140,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
 
         mask.copy(policy.cpus());
 
-        Ok(Arc::new(
+        Ok(KBox::new(
             CPUFreqDTDevice {
                 opp_table,
                 freq_table,
-                _mask: mask,
                 _token: token,
                 _clk: clk,
             },
diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f31671129c98..811dbc4ebbd8 100644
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
+    /// Require that `PData` implements `Send` because policy teardown may recover and drop
+    /// it on a different thread from the one that initialized it.
+    /// We guarantee to never move the underlying wrapped data structure while it is owned
+    /// by the C `cpufreq_policy`.
+    type PData: ForeignOwnable + Send;
 
     /// Driver's `init` callback.
     fn init(policy: &mut Policy) -> Result<Self::PData>;
diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 62e44676125d..8fbdbcf857da 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -35,6 +35,11 @@ pub struct FreqTable {
         ptr: *mut bindings::cpufreq_frequency_table,
     }
 
+    // SAFETY: `FreqTable` owns the allocation referenced by `ptr`. The allocation
+    // may be freed from any thread.
+    // `dev` is an `ARef<Device>`, which is `Send`.
+    unsafe impl Send for FreqTable {}
+
     impl FreqTable {
         /// Creates a new instance of [`FreqTable`] from [`Table`].
         pub(crate) fn new(table: &Table) -> Result<Self> {
-- 
2.34.1

