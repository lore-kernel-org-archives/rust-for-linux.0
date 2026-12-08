Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772812;
	b=IiUIcW666yuRbre2jbkCwg2GWHcYGoC9715Cokc58JjaTjFZMkHjVflN+bCYYMFjxQUE
	 kNYgedFzobmEIuOfWQnqmZopj7Z2J1oOvyppKJvUxHHOsCBskYk1vg0DxwPq9vYZeRhUf
	 JCnaNShLFVdr6BE2VO17g3IhDjxFHNDpUQgEF7TvBFMAFuwyYxL7PjJREmiowo63UuFiF
	 f5z+SkmLJcFGJgeX+ia3pCjl/SKoOl9RpqTUGJHvpGgVPMA9J19K/5d3/cZyYH3m0j2Cv
	 vsAw2mdoBEuRzmzojOTj04i6xyT035o3AXvLPGutv/m6l43+6ToUZsgO6BS1Uhrj1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
	b=hvpfW1MlZLgUeonR+I/uCw9bfyj4XucAXa9vTTpDpuyva3zOP4jyvXymsEXUTxgpFmh+
	 rPiLYAviBE4fgCmvRq9ru6qN5CY+TA9ojawEgX/Km4DQ13VAqMWg1V/EPCaJH1fYg2bKU
	 myAgrcz7LvXEzDiGRDMcdfHcQhAgtvy57/AFi2/xQatXKGe1bfdjqTf4qDaMLGnfExKMa
	 RY2Na9tZPyIDCewUMLbSF5JXT2qbRDw7OCsIcrwDb6k+vg0PNOf9XaSGmiYGhyPgN21eW
	 LBhaKjP6FnMgm9eTUeIF+1FeHnrIWED4hBFWoMLRoukPbY2b+wZyLpp8o4Qn0GBl+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b="C/u+tYXa";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF0606A682
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 23:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=C/u+tYXa
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso494985eec.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 15:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796772811; x=1797377611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
        b=C/u+tYXaS+urA+ERQRqZIb5LSuqkyeJnlrmsaPINZ9oMWI/fID3Kxx/Ft1LzTdR0FV
         fx97Fmfsd4rRSWgIehB6aNaonWJah/op4dZzzPLdYD4O/DZuskejd5atavXq2GNxG57W
         S5f1igZLunS7V7T3/mbLVaohAJmg4IBNbgVkIyXPZTnKKjzh82aSAoCLaZ/Ycc/YxKuS
         /YsewJnvth3mcG2q3BaKP8U08uzc0YhQLhMjHfjfY4FerbVlRi11j0dAk3gRWpWC9L7A
         fwBrgR1hxlTtcmDu9qJwtmG4Pi8n4Bq8IXcVlF8YeVInrxloaRbsRBfeibv0u1D81cHd
         BpAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772811; x=1797377611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
        b=DLkz0GviC1pJ3mirBqejk265ppbv7E9OKAo2K9EERYKBolDGAsz8+Irv2fTs1bH3KP
         Gg2Btdqz8PbtzJ3K4isHgJIVh6XMydc/17kPTw3skK38ftgKBJrQJrv2DXAslJHuis4L
         K6o0+6ugyuo9S3o7gCEl86t9tUK9h13MsJzutE5bD83ZnunSqt50zswsFkSXqXXP3VqG
         PT/R0yhJrJKqvlcvDQ1NJZuiHCMFjMvnVdNcnCLicz1Iw4qix8bDqV8AVVuvM8NQpmaq
         cSlbKb9JyRfCCHVSnJG8ahcqi3UeCyQVe4AWntU3pdGzLbpgrdTysJEAVrrquav6RK1k
         9CYg==
X-Forwarded-Encrypted: i=1; AL+hErH4qm9lSd4T9vX4GIwRwJAB7DOyQiSe12y9B0XQjM9I4QZDiEkkGHcMwSBly6Kukdr/ZgrBW2PVTDazCdDcxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNykSj+wyEFlLUsvdXMR4Ecl1lUB91PO4+0AU9WLvxXzr7x7nq
	X6OviRXu1M7+iB/+GD8TY6BvWrshuMGz2BfthTPrgen5Nijbh8nt9QOtBWa+CXja5kM=
X-Gm-Gg: AZFdTZcoWS4CZz8MacaPGlAJ4IGLoiP+d3gG/Y6W596dVsg3sVv8CMhU7a4x6gl9VHK
	pG1Qs3NnWrbWT6A8iL7vwsPMwvSkeqqiDFmfuAnevttCpiqWQG1GLZ6elN6a8jx+e7Tbz5fu7dU
	wvHboN3w5K+BIAUrZJhx6wosnH5J/FemwegzXowu14rva4/dMbXdQbCz8TIAvEhJ3obEr/ivK2/
	jDkT0/QkLmrsSxXJ8MzvTrRoM8m9rrDPDKpFCnB8GiIkP3fvwtgZOX+l63pZYuohK0NvMcYPf7H
	fTTrlZP6oLqC1MHEMwJJTdA3EotC1BO6246xIv89En3xYFhNekhGosZlkjdjzpCP+UtgejHw9aX
	GH/uiIZXc60kFHbq7yEGpryuYsACbOxdX7JWWw6/aKiYN5Epq30eHgWmykGaTzeIMBB25bdVvJQ
	8g8ai2h1RLtRB46mlIIoLKKBIv+4HyPnsYdLMdaK5Wql6KNM8CjmUieKLpifJzhWdP9OJeFc9MS
	r8/jom0XCk57Hzao6Dmg4okj1k1BzcQxnmdOsB0IT/ebNJj7PBF4zVPhnCPSJ9HcXa9PXtUkPKe
	cE2HpUaYdDcOaE/G7JOES0iWq+ixJ+saU5NP569Eic7BUdFYGmEnLYoP2v5ISTxBT7b3
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1185713eec.30.1796772811262;
        Tue, 08 Dec 2026 15:33:31 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm1373286eec.6.2026.12.08.15.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:33:30 -0800 (PST)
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
Subject: [PATCH v3 2/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Tue,  8 Dec 2026 23:33:28 +0000
Message-Id: <20261208233328.213037-3-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208233328.213037-1-pgovind2@uci.edu>
References: <20261208233328.213037-1-pgovind2@uci.edu>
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

