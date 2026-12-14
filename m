Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220940;
	b=WujIij3Qd6haATw3sFQu8wA56hy5tByoIec/IIcpAdfQw89hi684djcVZbmOzN1Momrd
	 vFjwK6V+Bzx5MUL16h3qwvweveIlK1kd2DjH2Vrld9CYRLFxYhYmKfQV6h1V7bLsTaunV
	 aoSL/nsGUCtSfh4r2LkGlEwiiX0yunHwq7OGmPcBV0ljQwpai+PTB9++gvFphjGOV1oCo
	 7B2DfnmhdmVolrEqSzkbFUFJQWo3w8ELKZhLOmcB5NaC+wJeSHMmTgaMgAL3cgTWTVOOS
	 Bz6DOXQlz4oNgzkHm0FmOAP17AnO6YSABIK1a45h2f4rD8zCDL3cW5g6fww0mSEjg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wPYPn6LUNzJUcruW0+R1XrKEmkQUHcH94kMIBxECqKE=;
	b=v6G+2L7Z6mTnvuaV56UatTEMuEtlKZyzEXq9FyZiFI+jgVMJFY/FFRlTHPIrAJKeSYXN
	 po+3zbcv0vP9pilG1X8B3qqBvpH+x3decenqpiSnyEnRa24xxOv8eH29B0Z/4xW8HTExU
	 cCzBIymKKXdYdS/XvTuqzp0P0c/D3/rkxDVePIIjegJH+tayjbVidelDbr1Pxjqj1NxSQ
	 JxsH9iRiUyDoBi0+V0N3KZl48EyQ7s91tnoWvdUDVzK9YWybUtnjUF3KkAN4foyB6pGaN
	 1PogXVVtwWMYiW+Ng4fvvmeGWS7avTNlVtY971r3dN0STIJIYvKSYCtKfsr9AFTW16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=oh22MPWo;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C878C606A32D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 04:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C878C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=oh22MPWo
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso5333337eec.0
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 20:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1797220939; x=1797825739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPYPn6LUNzJUcruW0+R1XrKEmkQUHcH94kMIBxECqKE=;
        b=oh22MPWo2gSlTKbNGU7D4qxHWERSV202VknKXwjDdf8izo6pPBK2ffUxhKxazIqwzx
         u0a9TjIA2bX2JxW6trkg+cF1mlO+U9j7P89T8j+Y7OgwynVjlujoFm3DqfJ2PxdUBbZs
         UkI7I8ov0bwezuNn2JEKReAZco2IFA5tlpQBP4cTLfzY6ng9u98V/crrthsTRQQv+LwW
         ddB9V9lToxCyHkeSNV89KBacuvH4e12dX6zYXSPMXrDmBKPDgy/XPatVPwJWNl6SK8H+
         K97p1G+jvKe9VRvvqOw9IunqkxesRCf0lQYzoV2acrDJE57sCUTkdzMFq4mndgzxr5+A
         8BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220939; x=1797825739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPYPn6LUNzJUcruW0+R1XrKEmkQUHcH94kMIBxECqKE=;
        b=iEGUIY0A8ti3GNXBJ1soHFugKX4KPaAn5SLNr9f3knCQoE9558Y3P8yhxIpqJs/bkO
         NoumJz17Yicy1WNeoi4XafL7ilR/siOaQW4Xhti0z8B+lMOcpoQLzznSmFJtaunj3l+C
         7IU8gN8wBdb1+KPunVQy9O5KrOUXK1WMkl60cQjkVuHTGzXYxsP01XMA9/JKMDoCLkKd
         6Z+VxPHyizCpEdDj8xBHUMJyI/mzsZFoiDEKa+DLi1ZBGQPlPyee50zSSCfqmwsSpiOl
         q1te8e/xF4WlsuFDik94lizCFRqkiKa4vbwNg1GBkDk8KvkpHwLEeiNIN9c+O8Oy1c88
         XhuQ==
X-Forwarded-Encrypted: i=1; AL+hErGw8wLbdurxRj4h528ySDQonnTxbObNLbMX4nuylpF8EtSbkw6IkRQbVapnyMahFxCrUli8tp0DJL8/4+ZgOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFBZW2fjwEv8VInjQ8roGd/VjNDygBEmpVUCIEvFexWiTPWlZM
	B/LCeEfLCOcLIQiPQ+w69NkGeZdMypB0ZssTs0Lt0gvQtdGbXa1lEvFhLkDkX2jnsg4=
X-Gm-Gg: AZFdTZf1CsCOZN5tYrkcBWr/DvPAf2M/Zyq94Jx1qfDibX634h9UnKhU46k7UA4Wqhk
	JbF9D+JO/Dlmp9pEIrtRCDJfGQaJSGh8ejNRrFWVfuZ01B1QEhrFa9VfRmycO6DAA4xzcaZ5ibG
	1N9+494aHI/o9CZHxS5iqcWSUccd0Y7nUHIM7IzowXYJZn25pvBKw+XejVkB3eg8uydkI6U8sbX
	J4im31WKhuXJtEBEZKISDUmFR7CXcgdQeAOSqDM+pth6kk+vb+qxYjMKrHLh8Zi2nKoL5Svzlzw
	DwVKCCXJcTGPS/XGfTtglOgPW9iKy0w4aEX4uqg0ur7f4+YodRoZRWDmZQJQ1guDzBwJa0NumWI
	85arpByc8GsCA7tE1x/ywpHic7vzi1woz26ZerkVvYpqqf7IRsgNmm6JrWRQ5Ol/zWIzZKtBLub
	/sH88QSz+5SuFs7M88iRlQ+3OesbU4sVI6PKzkPA3yz9vj1ypOpQUnxjzJy70SoqJXeqHRieHvN
	HSzF76rkyQgK4DJskm9d3MCa0N5Hr3AvNQt5EIupX0CEwcuiw9UCb2YWyrKmAu35bkmYxkVz+Z3
	rA+8HjrSO2ftM1NKRNUB8WKgVFSjJ+UgdtPfVxt6AarCYkqerJnl2Vtu13y2IeaBCuEmA3lBqF0
	EC4q0hDwT5P13KA==
X-Received: by 2002:a05:7300:7b92:b0:387:4814:2c64 with SMTP id 5a478bee46e88-389f6428ca1mr6978624eec.24.1797220938943;
        Sun, 13 Dec 2026 20:02:18 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm21906274eec.24.2026.12.13.20.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:02:18 -0800 (PST)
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
Subject: [PATCH v4 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
Date: Mon, 14 Dec 2026 04:02:15 +0000
Message-Id: <20261214040216.288458-2-pgovind2@uci.edu>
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

`_mask` is never read after `init()` and does not need to be stored
in `CPUFreqDTDevice`. `CpumaskVar` does not implement `Sync` (or `Send`
with `CONFIG_CPUMASK_OFFSTACK`). Removing it is necessary to allow
`CPUFreqDTDevice` to implement `Send + Sync`.

Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
 drivers/cpufreq/rcpufreq_dt.rs | 2 --
 1 file changed, 2 deletions(-)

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
-- 
2.34.1

