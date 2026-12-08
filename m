Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772811;
	b=ztWrKIp1jpjUubbXFMtCgPVIIaxwL2WnClGXzLmd7aNsHz0W48XbFZZFH04tUQh7NKeE
	 5Pfqevl5460TsUaN9f8gtdyN/MrxyVCDU82ysF9suFnIQs5q8GliWB4E03bpbtRQeSpSc
	 2LXuzcMkgIV+/Ls9gfnWvQn+wxcFj2UwXlCzrsfATOm60JwTJUd3Z9jBipMMnWnFnzDHO
	 /ADYzBlR8aUUESWdk/vcBq5W+ahHOKy8wFx4QK6f4+TdVCn+MoWEGYL6TytVbCEinOVIt
	 enHhm2iPESzIiChWkEl5RygnQ8s2y5MTgi87POOJV/Ty+KH9/pAPaPsMYrmfmM+qX3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wMs34Xb7SlKb/nv+6Rwh9t4Z1ALwqoUGgqhQeLUgiTc=;
	b=TJIN91+1ic0+tOaBl87TYffD3wXoUcpX+O8UNpT6zo5ENo/pc30xRmo3TkaYCAxTAgHR
	 DTJ+sKjcXKf6V5DYNAZi/DAk8LfgJBk97LIILXetUme3vu2sqtMVilqzdZtwZt7+jxSXJ
	 /OF/XqPvydzPAKuinGR72TfGYSU+VoyAAAkFMKkRMIFKPmO1RlF1DnO/SkWiWNSdUjTQa
	 rVdVeFqHrSRk5ufgXY6cX6uqoF+Azm5nqjbIFBVjiG6ow7eD1UMrdQOFzZuBYDHw1Kat1
	 Aqdodeg0i3/60FmR6xnAPiLLKTtk+Gkj4L+TWxKqQmuIYQ35o5pv/XYhb98EilkKQwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=J0cF8Bck;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDED606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 23:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=J0cF8Bck
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so635704eec.1
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 15:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796772810; x=1797377610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMs34Xb7SlKb/nv+6Rwh9t4Z1ALwqoUGgqhQeLUgiTc=;
        b=J0cF8BckwffdGazyUM6cXxH5lEcFfEmFNCK1MtN2Zgbr40MEH1t2aE/TMHscinbPCA
         KpjE8D2gKsqvhIU/QouJuMOM80tesbsGhe8fh1mqn1kNPzohzSk+lCfzUPxj50ED+f92
         1LffKEDnZJfyxuPe0GeIRVingSiNXbuZUg1EGV9iY5PajFYT8nHmZxV08IyfcT0hHPTE
         bS0yPq5DOuIEgdDoar8pyJTFepVCxcg6mHyNqT8C9hVihjtOmHcG/XYymCEXEw0xjya/
         AS/PQ1dyCtb9b4Tru0o2gSFNFeue9g8BNiagidfmBWhThis+8MeGLp/nRw+SBsa4Z44m
         Trwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772810; x=1797377610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMs34Xb7SlKb/nv+6Rwh9t4Z1ALwqoUGgqhQeLUgiTc=;
        b=kqjdgoa9W5g+dGyzZI3fTq/8OZGSEQnPmUgPqjacGzvo10bjBuJA+XWyXNfsvbd/6H
         ao2gHNB5m/KSvTvD8qQMbaEkDdqkvM/XNOXFX80I0JPls2gmgxUYGohRXPNqbdWKxkLU
         cZDi1k/tKNWssHsCg59nSJTcpZUL7zF+Ph4vnRFhzLySISfTC6dgzrj++JKqJ/Vh+HvE
         nI+WFlOw5BaiMQd2FVq0uHID9EwxJVSpbXF4feNh3h+rLEsqn6K0eEYBzm4iQ11nxVhH
         Dv6TnIHyqq1v0j2zCGcf/xogZAtUEDnDS6xD+SQAByx6nLjSv07yFvv9yX0pN8nAxtPG
         BOhw==
X-Forwarded-Encrypted: i=1; AL+hErFTHQ6bwnXfOJs5MlIVYo4gyPnK5MgHqp6DYD9IdFVnoy4RMNDBcM9IdB5MiTrIXolRw4PfD1rFD3rH2FddpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQoCLrmOgQthIBNVANwvx+hIINGg3ijMqNz2h1+3/T/3SS0ISo
	YkMbOa+MHhiMLaTTraRdhioT2WxGuWIjed7WgxDHr6o+XY10/SFI8d7gPrAO5SWNbPM=
X-Gm-Gg: AZFdTZewqtjarPy0i8SWMGq9uokf+wmN6blODj79p5HUbrPGQQFdG4REkhsBd+KajUT
	mr5yPzBf3Q93DVz1bU7lrwT+gT/96gSiWhniubxdNliU5Gysrjmi+BMinez5wtHV1vsqodXgAwR
	t/nth7nG9kB+kc2CfJUe8YFsOvqMJJozvUCOWJwql2OZBE46sqBiVR+HNYC/0Slyrkq1YhN/wAw
	h1HRR4lIhPfCLYl5CT/pUkn49bItIvK+i/YPuGz7tmOBXKBFY40sFG7BkLUF6Uj9U6am5iMweYu
	eA2k2dQ5f+PPB+7Yeg3nfUXGKvwSsqYdiG5x8fT9S7jwYfLtKyQsa0FN0j57e4mjGqJCmm+ByEO
	7lEEeNQ+WeyHhr5oBwpP8la7SNNLVCLP3DyuJ6D38WtXBCpES4f+QnpZ7FT8phQa/YeiwivleYX
	4YZdsbsoAZhd/nUBPI9dAzv3emj1wCGn8EdrnuhF5Ac/p8Kv1VHwkGx0q5RwF3xPBeTXLpX3nxQ
	+EIuv1lvVwPfA6lfMTgOnWH2/Jt4O6oNcYiQEmpEvYc5V6fuGmLqlk/XKYoSqSWWrukiV/eUyjY
	6MJLZAjEDyuvI0JgFxxAEanGb+0g9GmRgTI6zvLB/Nh3ps4DKXqcq44PQ9FbuhpFzFnw0tbJOcJ
	nfUAHVTCuf15tag==
X-Received: by 2002:a05:7301:da86:b0:386:b089:3520 with SMTP id 5a478bee46e88-389bc52126cmr826713eec.19.1796772809614;
        Tue, 08 Dec 2026 15:33:29 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm1373286eec.6.2026.12.08.15.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:33:29 -0800 (PST)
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
Subject: [PATCH v3 0/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Tue,  8 Dec 2026 23:33:26 +0000
Message-Id: <20261208233328.213037-1-pgovind2@uci.edu>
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
Changes since v2:
 - Split the rcpufreq_dt change into its own patch (patch 1).
 - remove unnecessary copy of policy CPUs into `mask` in `init()` of 
 rcpufreq_dt (patch 1).

Changes since v1:
 - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
 - Implement `Sync` for `FreqTable`.

Link to v2: https://lore.kernel.org/all/20261204010823.10596-1-pgovind2@uci.edu/
Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/

Priya Bala Govindasamy (2):
  rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
  rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`

 drivers/cpufreq/rcpufreq_dt.rs |  4 ----
 rust/kernel/cpufreq.rs         | 10 +++++++---
 rust/kernel/opp.rs             |  9 +++++++++
 3 files changed, 16 insertions(+), 7 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1

