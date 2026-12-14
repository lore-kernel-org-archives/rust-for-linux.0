Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220939;
	b=qvKuVkUYGMzUe3eABAFqthfVDefCtBlgVgs1gf9oLvgri3mAfIRfiZvv/RJbs3jyIV6K
	 fifmptSCNCBlTSdMNjwsws1aFgmDhQx0tKDSsUcw7RtW2rUf3LugKT1QTGs+XLjHglb8F
	 RL9ERiysaJfSaAG6IPtSDeL69UD4uyT7VdPLfft+PgAiwo2KaellEN4Z2x5iyrmVePvnD
	 XJ12OSwe0T1+sbNu7kveE387S+4OqvydxUKmxo/uhBi4hx/5fU/J8faV7KXUMOUlNkAMX
	 ATY8L2EVo5Ouu46fPyJUX5ogrzaznZSbYLCjmVs2mbkMZuYwTztN/cjnDe6VjWSokSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7rAYcjgZVV6sZsLFaiaL+fMAwe0+v1An7tp04PBAl5Y=;
	b=ri07AOPtJG0DaBQuPpAXSnWHFBNEmnbgbJ4otIT19gqWrjrDZoXi74Q9YXnffhede9LQ
	 gsGB6dP/71vwC/eGRSK3BPwoFWQu0zCN6aQWQtCXtealdYr+MRyxn3qcEyDedo3Tm1fm3
	 kL1wA211hxqflfRWX2FIW1dNPP4HBt9MZHlKXQ8+FB6aebcaO6235xM/l0i5Zvdo6B9KL
	 vDZTQMyaaZhxYhbvhDCgQ9FHzSpXwrSqVepwpKu3NokL/bU7WGaiY4hw9bshxWoWTlNgI
	 8yz+zubc3LLQTAS+i3vjXFstQG21F5Wskpv5RRKVhu7AiqsMnxiv5BgKg67Mkvz8Atg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=CFUm2gZ8;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7D8606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 04:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=CFUm2gZ8
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso705873eec.1
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 20:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1797220938; x=1797825738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rAYcjgZVV6sZsLFaiaL+fMAwe0+v1An7tp04PBAl5Y=;
        b=CFUm2gZ815mGITx/YVjjSLAOw70ogyOErF0cZ+rojQ3AQjj3PEG6XYkv/CNLgBeCJM
         FoW9TZAzuV5MYfjg9OX3ZVJYq944I0RdAVzyblnvZLyS2WFI/x+xGTtAc7mMB32PXkeK
         3ylQtFtGDCB0zgNQ4n7VTSTh/qnBQlpTwKMFfKCbZxgsx134tZiDdPXZbmWtaJd/tLjV
         f7iDVzT4tdkKC9JdEyZLluuPEJyxXrW9t8DlDVhvpq3Rt0CQKZGDl4aD9NnGINKmTclb
         QaZ70xdyhCqNxBgUxcAMeIIb5skzhR/Fa0N5CYrCpNvShA/f+z3rSUtdHoF2ENDrlpBn
         Rueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220938; x=1797825738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rAYcjgZVV6sZsLFaiaL+fMAwe0+v1An7tp04PBAl5Y=;
        b=fmNQ30i3eqgY6ggsZRuwaiNNgDhAFt3lI3WvTo+e1LqvWMe9TFmmT3aXoc6fFHRMgh
         GUHQzQylNnwuh5fir6Qq/AG7lStUWekiG2s+yRrowum0nfYRV45VVWhA4nruWXi6AK/V
         pS6t0fEoul6gUWF1aiZgXtOMX1TieWoGURXz3J7TkgobfRNwKepUxslKwpsmyNkinPBF
         pjBPtc/ZTidyLE/L0/Z/AyTRf6CUH43JhHZGjBO/pXIpz6EwMTb+xisRus3q7QK7KrG6
         psnp9PE2CDRrqtT8Mr0eAXkLoVv4dhMrtDD3fvzsgIOXuV1tgFvWpHaBYcV2sEQ0jbJs
         wE1w==
X-Forwarded-Encrypted: i=1; AL+hErGDtwBYVpiO5jVVLfiUOjZ3Xt4OZwMy/QnLra3uIcNzjWtqpceQDXz6ebznobH73cIbelS5ZvLFfT/O7d3kDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOzsvBLwnBC/roQr1zGD7G/BJR9k4hWrXO8H3VDyvW2SufuLIL
	qVgWUHEQ5yVRCRqTyZBlB/NtspQxn6RQqLFrxScWewehZJxsNmuIH6eShbmy2PdWBOY=
X-Gm-Gg: AZFdTZc/vbmIApOTyThDvYn/HDmyRHSbDwWDeSiTgcg0hKLmGiVw+sR0pHL/n2+6NFh
	/NvPrwf+BzXcb3j+rKwvyLj/V/lt//SZWwRbYntWW9S37VRW2YGiWCVL3VrvJyc1jL9iuVp344V
	89Cx5c+vERef4TPN5AgMxhCfqGjy7RW5QJF1ViJyiFLF4j0USxaW7e6QIHWrZnrIGlH0Ec7ANpu
	pvNbCO7wsq8sK1fGs04FHRWqlDvHRFPUVPRjXlQm61IbjAnMkC3wDSsTMCnmQuxQlujkjKEQIsB
	RcxEMDvJFDjl3bzOIXCQhtU5hyyL9WH5eHA+Ns7zRLgjgtEc2H8ntFY00Q8hKGuuBn9tW678N8T
	FU/0hdDK/lp/vmWGtUG0yZ6bFjhqbRd/YK6dZwXrhJ2Jjyv3mQAGT1yEpzUaNFvgLjXfXcboQEp
	u7N+MM4LPOkjtEcJT1IeKJAfc9pZHxTLLTtWXle5J2UOUmtv1Rx6FFOH7amblfWqL7C/7V5hU5W
	0fd/JY+OArF9DlaZ1mjgciX9ajlFcVpv/EkGPoxB7Ah/tgq9GIUbASFQwFM3rg2E+n0CBUXRrnW
	4wdGuXc8O7Js9dSXbRi+KvGCjkymx4SgKBujKKBQiLvn8vtQqgPzNVw5XH4LavRH0EE+
X-Received: by 2002:a05:7301:380b:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389fc8044bbmr5335117eec.5.1797220938063;
        Sun, 13 Dec 2026 20:02:18 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm21906274eec.24.2026.12.13.20.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:02:17 -0800 (PST)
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
Subject: [PATCH v4 0/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Mon, 14 Dec 2026 04:02:14 +0000
Message-Id: <20261214040216.288458-1-pgovind2@uci.edu>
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

Dear Linux kernel maintainers,

We are developing a tool called FerroLens to detect potential unsound
behavior in Rust code in the Linux kernel. The tool internally uses an
LLM to detect bugs. We then perform manual analysis to verify these
reports. FerroLens reported the following bug in rust/kernel/cpufreq.rs:

`Driver::PData` can be moved between threads and shared across them, but
it is not required to be `Send` or `Sync`. This is a soundness issue and
no known failure is currently triggered by any in-tree users.

Patch 2 adds `Send` and `Sync` bounds to `Driver::PData`.
Patch 1 first removes an unused `CpumaskVar` field from the `PData` used
in rcpufreq_dt, so the driver still builds once the bounds are added.

---
Changes since v3:
 - revert removal of `mask.copy(policy.cpus())` in `init()` of rcpufreq_dt (patch 1).

Changes since v2:
 - Split the rcpufreq_dt change into its own patch (patch 1).
 - v3 removed copy `mask.copy(policy.cpus())` in `init()` of rcpufreq_dt.

Changes since v1:
 - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
 - Implement `Sync` for `FreqTable`.

Link to v3: https://lore.kernel.org/all/20261208233328.213037-1-pgovind2@uci.edu/
Link to v2: https://lore.kernel.org/all/20261204010823.10596-1-pgovind2@uci.edu/
Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/

Priya Bala Govindasamy (2):
  rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
  rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`

 drivers/cpufreq/rcpufreq_dt.rs |  2 --
 rust/kernel/cpufreq.rs         | 10 +++++++---
 rust/kernel/opp.rs             |  9 +++++++++
 3 files changed, 16 insertions(+), 5 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1

