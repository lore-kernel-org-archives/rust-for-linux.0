Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772811;
	b=Y/DiXUUpnEyXRI5xNYqL8HA0EvLxPanB/mYCzmbo25hFgUwbVBPM5jVmzvKgvlN9K5nx
	 5hBo+VPoxuAXBVtg7nYvx7TQiVnPBTuvDXHmoo8cVBEiPdzfvwvsLm2bMcqrvVEtpjEnV
	 trUC5y0fUtu+vfQVYTMfTCvT62CxqM3SD5NABZzacFPWUoSnaFx7pVAxt68loUcAo3dO0
	 fGTXTJ6H04lrkAdFbppBC8AsXdNDfh8/kW12DCcbvaNdEgbOdHuEsA0I6nRbnSCsm8n+I
	 jwNs7aaSridBbY1O3665xFv3EKXzA35Ns/doH3SiFWpOYsdXmxpwcxQKGW9k5TaEWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dbvy0Hq1me5sY9NbiNz7a9Q0+PIbFlD5veXrQGzs9s8=;
	b=Qv/bEOKb2O4QXb/hYcaesH6+0Oex6XV7pgzW4L3F6SYJ3Wvlow92jyrt0XoqiVa2GIlv
	 1nIs6Z6xzPmdecQ4poVoQN1ixDaWUmCOH+fGQVBxraMJ1X6lqBrgBdJHp2//5NORL2/n+
	 BM7uaaOIndBjKqe392BGyMzUlEORwU11IuxNOR41PBQYSWtfA41gnIRVer2B+ODKTPgBY
	 WkJWRHfo+zd52k8V13ZNadZNfzcXqxysCbGSIYzE+LL9p0qIO12PUf7LsWtMnrFl1TtUZ
	 m6IDOU9acPmnG8NE8ER8yaquIf6rcdH+m6aH9qGIc3zvT7G6vSSgk/LvOnIYHC8JcOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=j+9VIyM6;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606C6606A333
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 23:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=j+9VIyM6
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso645421eec.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 15:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796772810; x=1797377610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dbvy0Hq1me5sY9NbiNz7a9Q0+PIbFlD5veXrQGzs9s8=;
        b=j+9VIyM6wyJEhS7LTjXwGofpZE1+kbTlDSENCfD8b/cKLLoPuFthjl+cyE9z3ykaqA
         DxbSl9s6YHfX1OVwyhNgz3MQgLmfmqJdQyBZt5nHZS+IhF54fHp0wsMnbe+63zASEEho
         UTmRX6pEhSq3sH1RaSShRi31B8odUvZ0FVWh5RPjYOncRIO53RIreqySpghxu0wo7al1
         1sLjMf2chw2n9Kv5yeI1KQzHeNjXdpE6G7bai1BozUM9OTf+oMYx/iHr4XC061Ttb+JX
         C1wGmNbfrl2/hZD+SSE78+MwbotSCWvrdXYvvMb+/cVlEYQYzUJSvcK+Cp6WAgpj9xd+
         vAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772810; x=1797377610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dbvy0Hq1me5sY9NbiNz7a9Q0+PIbFlD5veXrQGzs9s8=;
        b=VMXPAD61aqSQiBazk4mmrfeVqYpfcA6o60pp7r2xynEBazthn1A7Ts/5PUbAb0mytw
         Ua2qlcrMRaXa2QSZODDYt+HuJ6MWZsth48yO9otj1G0t4qZkfBe6tiijhd1uDBMP+kRQ
         S1c+mDsh5j/llBFrc6UeQJK3B6hpF0U9RQjc7CJu+P9y8v7rhUKDSoUcets0mYiXG92Y
         Mj6Vo4ha+0U14H8cETDxDh3j2OOiZw4OUSngTavMZ43ExXOktNVdGz14lkr2MEVYeHbM
         kET3tcWxDopyoaB8KsayHMOa8n3CXxD5AwYgrTyv/5anNeI5CW2G1hglktXnS+2cAVbp
         NjxQ==
X-Forwarded-Encrypted: i=1; AL+hErEgOIZXd6Bsg7fE0/W67wx6LS6brZY2aS9nZukG73fPt+vLxrswlLbpJesLWSyi7MPyx0OnQDX5fSUVyFVKqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEWWAchT0eBFZKJ1X0ksy+qSo5pPlfs9BJn14bJ5xRTCMk+jvy
	ZOObj75pyxQMXA5ZtpcuDqSBEqsKGbcw1q+pkj1+GjDgVB62oGF18pju1iMWe95GvcM=
X-Gm-Gg: AZFdTZfe/og5H3/+IYQXlZEEmcIfC3bJm6URoQltHe3t9IeEy9FA805MdQK1Nq/pdjT
	M7WreV625Ery0AJTdOlbgH/IwWg8QVApbncWnE2NQf7fFSZRBOdY3zVdnNTnAGApwuT+aj7zl33
	mTF5yD418SlvgxMcP5eea/rwq5KOA9tn0a2v+iXev758zx460k15utvxk6CMG1wTKTLKL8K23m2
	C2RYS+9G7tUZpiRlc1X7FHDWrXuUgyxchl9A2SM5NIuCkVdrf3zHrtTTRjpwoyopt/TTVrK68FS
	FNJjRBpv9AmoKkoiKNFXcmyR2bQIOzdMn84ZHhIidLqw+Ysent7t5OeB/VqaC9ozS4iX78PrR+8
	aQz8AlYi18+UQDIcEtxikYXc5C7o9C0C0N4ySv/hyhvBwziBsu0CuZxETHc9POe8yedXYGMhkah
	4TC7R/vGtdxH7ln52eIchMixu5eaPkWB5gyV/LI0rTGtSo11lcZVDIrWY2p+3AzVwb7R3xWv/pL
	tdDJowlg3KNFH+/oLUPJrUEe+nrH2/r1YmH8QQUvh4ejObOyBDeSj4hv4hvpFGX2mWjl/iHyAJO
	JxsvmbN7p1ZtWGEy6Ua/k2nGitpRh5BuGUGDVxoFXYIEk3luCYRGo5Mj+d1SPO/ojOeU
X-Received: by 2002:a05:7300:f894:b0:387:235e:da0a with SMTP id 5a478bee46e88-389bc5b43aamr834671eec.22.1796772810395;
        Tue, 08 Dec 2026 15:33:30 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm1373286eec.6.2026.12.08.15.33.29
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
Subject: [PATCH v3 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
Date: Tue,  8 Dec 2026 23:33:27 +0000
Message-Id: <20261208233328.213037-2-pgovind2@uci.edu>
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

`_mask` is never read after `init()` and does not need to be stored
in `CPUFreqDTDevice`. `CpumaskVar` does not implement `Sync` (or `Send`
with `CONFIG_CPUMASK_OFFSTACK`). Removing it is necessary to allow 
`CPUFreqDTDevice` to implement `Send + Sync`.

Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
 drivers/cpufreq/rcpufreq_dt.rs | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b7a1e7..69b1ad66f5ac 100644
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
@@ -140,13 +139,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
         // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
         let clk = unsafe { policy.set_clk(dev, None)? };
 
-        mask.copy(policy.cpus());
-
         Ok(Arc::new(
             CPUFreqDTDevice {
                 opp_table,
                 freq_table,
-                _mask: mask,
                 _token: token,
                 _clk: clk,
             },
-- 
2.34.1

