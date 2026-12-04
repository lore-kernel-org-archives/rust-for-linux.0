Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346506;
	b=VapjAypQc/lujFqHzDlqs6q0Zxui2D3PJTvsj1EhihBqwoIufSIyQQj8mo6ErKNQIFeB
	 aJ7pu2pBdp9QYsNFx5Rip+RXMxOlWiCkLQnnhsCaISNsiC4FD5lXuJLp5f/1Altf6TYEI
	 fo2cv4Nj6EC+wQF6QqIz92rjgxNv/efpQxxbHuLxTB0ni71B/qdGjhabi8V4GHpVrSb88
	 gS4NPmTn6PSJM0+WqXLFSaqrbv4LHALjhG+D0BF0xK5loJaWgmyC1bS7qAxvDyjq770q1
	 imQmUjLgq2ap2t1Kd7fm+Zcr4Pcm5N1TptMd7Kp/zpqmok1KhTO6fDTLNBuwOqWZNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1lF9cv805vjOLRqLUbeTIQ94WIicHnGJ10hpN4CyWnk=;
	b=kB7KSHTfRQI0R0ilus7ial2/tG5QsDCfCsPendDwdRR4cdftO9lLC+BBahggmSXmTqvD
	 1E72AaiZw0l7jjpYnwxPxPEL8moqxlaaVXnRq/7guu2LPFkZ/GSw0kwexYHT6jBdWaMjo
	 TSuViSbPK9Heu6sHN6XE958hPzdFbCDvE420ZAYwE4JpRFcxZQ+iVouNKx3C1MUpaLGkp
	 2WG2ZHWcyoEe/1WZYhFHvmDdwrcz19Wli1Bd0YW0D1HXfmyrJjIFGlhk9WmrruKmQ9SoO
	 ib5MjPsDGSv/0g4sztLd4Ii0xij5+2CNWWYIRFoQleX30ARw2FeNZeB4L7IWo33sdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=EsdJYc4i;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC0C606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 01:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC0C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=EsdJYc4i
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so532761eec.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 17:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796346504; x=1796951304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lF9cv805vjOLRqLUbeTIQ94WIicHnGJ10hpN4CyWnk=;
        b=EsdJYc4i+F8Ub7i/7NJNr24+3okZi3B7eIYkrqIM8BtIBF+2UUhy0Jyu4zGOE7v/FU
         dD/8OOsDaIr5vqgqJvz9wYwvW3r+Eg1516+YYWdRVnZK8JzibmJWcmZbgzsMrNWCm5AY
         T+efG2IqhnApWAZIg2vltyoWWr1+aG0d5/tSRE3Ettc+DHVO5n8Jqck/ovKoNEy7Suac
         sT6/jI/KOvv+pbYkDiCjg54yaVIZYV2wTYWq/DUyGCpXWGus6VjX3dn/w19GbB1JxxqX
         47N3rF3XLQ1S8o1ounB0StSwZWUB+CwGM4pOd5XkYfKori5XD5BcoG3tK7t6oZlPEy1Q
         aaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346504; x=1796951304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lF9cv805vjOLRqLUbeTIQ94WIicHnGJ10hpN4CyWnk=;
        b=GZe+NMtAERQ/zEmQ2HAU2WtO14TC7AIvTcrHUNkBK6yNIiDLj/Xou007//SuJG/3uP
         BijzxlCEAo/s8D4pJsb+IqU46a6nStstAoS/B9jf3WvvTWyV5AVGt8H5i89gEpJO1Cg+
         UYCL1b+hn8hS8B/nfcWoXwNSG4OTzH/k77/gwM5bb1EWP3Do37rNfl3g5D6B7ov9ypoA
         DkGopzJk2dCFwA44BtGOo94T8bz50yZQF1Ui018WIRNGCwFLqHcvyuZLhuzilJ1BpLUW
         c5M5Ie/iChLtQ0BLTBqfk3ZnejWOAXKuJ88Aj5dqkImo8PsPRs6tRNTnujlhYEwOjbdu
         ICCA==
X-Forwarded-Encrypted: i=1; AL+hErG9EozFBpkIn7gN0zDtZHQUc/UplB0H4SyCdk+iok/zuIdrc31Xwi/+UlcWeuz8QtxrBqqta7ZgI0loLQqP4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z82HOWkVBQFltWg+zQthx6IfDU7RnTUvSgr/Bh3OrJaO11XPPKS
	17kyRA6sqvKTc/Kh1+rpiclwZ7Z8yBUBXdbw5TB5X5/5VmHIIO2Z+OVTsst2PJBIsG4=
X-Gm-Gg: AZFdTZdUi3ymCZNXNcqq8PK7CeLZVezlCwZYFkMPxm/HYUtTiaiJujLL4tjX7HuX0vw
	SFbVaFVtuLEosHa+4ttvrCrf1WmZYTFfyhI3w0bq3Zma6jsXC1L4HvvdoG3zIQ89nrejhELg7c4
	wFBSVeAE+nUVDMGx/V9WXKKfuyOCcC9oV/8q86oZM9e/QRiMgSpTMP67skYeuzDifOObXTIFzLx
	VFCndFYNnxRnkUnYJzNqW4574EzVHLDbWGkS8Y3zGK25wMqZavqKeHZqAtx2VrCwjs+0TElk1z5
	iWw2fZ32fJqy/2bdoHKywB7DqFF2jUABYvgcJX4K5FLjwOojH43s1TcHWehckzSHPNGPsyA8Vsf
	45XnH2Lnehd30afioTw3aaVtyq7R3WQUf/r+x4YRyZmWjOVLbn4GtqZcojre3IFk/qMM5lNTYfG
	sqwIJcwqamW9PuVf0w6N6F2EQrKkm+V1DW3ZV25qVPSBUpFqC9iAAtA91RLWo86rKS6aBO98ej0
	J5gUPnKkeqB9OvO/w7hY3/0ERCIez9gpeg5DuF28bigI0wMZ9gr+5msN6lMcfAf1pK5s6K/s5Or
	4qT9mKjQQIk+R+oJ7QVtoZFj1V2IEtmSv4DKWBl6M336CWYHeB3kT2LJ6X9PVyjkneO0qZt7meZ
	yT/gHLSIjahEcCQ==
X-Received: by 2002:a05:7300:cf87:b0:385:4608:5679 with SMTP id 5a478bee46e88-3875217d82fmr450824eec.40.1796346504416;
        Thu, 03 Dec 2026 17:08:24 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-387521bb368sm1914910eec.10.2026.12.03.17.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:08:24 -0800 (PST)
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
Subject: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Fri,  4 Dec 2026 01:08:23 +0000
Message-Id: <20261204010823.10596-1-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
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
Additionally, for rcpufreq_dt, remove the unused `CpumaskVar` and implement
`Send` and `Sync` for `FreqTable`.

Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
This issue was detected by FerroLens, an LLM-assisted analysis tool.

Changes since v1:
 - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
 - Implement `Sync` for `FreqTable`.

Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/

 drivers/cpufreq/rcpufreq_dt.rs |  2 --
 rust/kernel/cpufreq.rs         | 10 +++++++---
 rust/kernel/opp.rs             |  9 +++++++++
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b7a1e7..0479f6d3ade7 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -45,7 +45,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
 struct CPUFreqDTDevice {
     opp_table: opp::Table,
     freq_table: opp::FreqTable,
-    _mask: CpumaskVar,
     _token: Option<opp::ConfigToken>,
     _clk: Clk,
 }
@@ -146,7 +145,6 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
             CPUFreqDTDevice {
                 opp_table,
                 freq_table,
-                _mask: mask,
                 _token: token,
                 _clk: clk,
             },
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

