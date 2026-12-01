Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131994;
	b=TTrqVG8EDeoj2pAoit0jgx/PpLR6ujLyTRkcxeQq1E9ecVor+7x6JedX/+y62BVfxa1U
	 r5/UxtcBG/TO2dYbO6tmApKl3+/M41EQRc7aWbKkTYAAfOnagpe02+cu5sgl4IHq59O6N
	 wMWWpt3FjHGG7WxgvAGdS/Uv4RFwygunHPSqd6CCd0bFDAfXJQaAJwpBa3wHtmfwTjV+J
	 8Z372zayBYbNLLDYKJxCP6JwuIgS2bp4PXFagPqf7wEDEgwvTaR1dOi5u97xar5uawX/o
	 s8e5QZ1axAi4c8yZRHCX2PNavJaiBtv90OXDi8vovBG7AWRiOfaZLEPGIAcbbURJ0sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
	b=nNOj9kw2/ArJCODT4hVFXmhUWfSxvmLqShGwt7j/s9Dgg70XiYPIfyGi41Z90sDXTRGO
	 PL9cpP1rF49wGCEZj89aBNQE7tJllsK37LCURPtt0BgSqjNzPOzT/2LrgVrodWgm/I2IK
	 XH+A7nd0Qcly4fpy7rhEpc6VLJ1dEC0eRe6Il3+OQAl34vXZSiFLDvNaogre+YnTNXil6
	 a9Q1q30Pmaf4C0QV1A8071YqZvy8Fcsn7Kwf/inqG+CvttRGRD1QHen9s//tUbpNvQ+r7
	 PcxTI2DwLf+lQFqX1Q/WZTa5H291Ai51W0qiDMKKVVpdZkjUrG4GOdhwvI5Gtdx7ZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usSmYJsw;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82544606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 13:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82544606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usSmYJsw
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso5426394a12.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 05:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131994; x=1796736794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
        b=usSmYJswSIqt76S+8knUaaMROj7i+Dg52/bGmOG5TU6rgtmD9PDNpS0yu1rbYwQFs1
         QOvDdQt1X6lGWLNbU5e91ZMNGsS0sxeEgl3B3miJMyxBF50Aa1b6binu507c1X4vPY7o
         xQDlfHmGyYTD/3OVDFREnW5QhINv6mytLV3mpWivTjBht/UeVRohPAGl9xtIhcVIEfnv
         OrSik5HYW7E1f+n1N325NihAtii5NU1WCh7nwf3VQDPHeY3DJOdxIulVONsI5/+J8FIM
         uHVZlFQF0VD2JJWNeP4rl2jRWeOD1VYf87LbXqOkyYj9F8Ud2Oz3UecAtJlH2Q1eUv+7
         u7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131994; x=1796736794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
        b=WYAGa+Afo5Lb5AoQgZ96EW2hCfgfb5jDC15+8bPMm/NNOym1g/tLWqXtc19qI5t3GM
         cuvDJgE1/ndK0YXQPSBdSa9acIQ3IOaC6rpWBJh5kmHx7AjzgOvXyVTC4BO5PA6SwGI8
         MHCijzBKHrTzfiyUt9VMpKz44QnY4TcAaWQcdQhVx7lJ9B3ihZhMLOZ1qlqJbeboltfJ
         CUGBSrKjwzOxjSNyCf844SQwYYTYGaSsaEQNr9dZ8cgqDuxTqwU/jsx6IDEqoKn/Ndup
         WzmeHjU7k4C6I4KWcdSnfYcOpy7almQ9HReIRe8l07Vq6oqsYgjUSWQHAXLuPRgMU73u
         S/yg==
X-Forwarded-Encrypted: i=1; AL+hErHloXXTGjnHHkdZ16U0Ag9pilQ6ppBKUfeGSsVS1S5OlstEqnuiFhXljILLVbEfdbtNRMkt1M9KkXH97QsaLw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9CfpeVU4e1H9Neyk6NkOJENABCt1un/dSL/xRqkaWC1Hl58pp7
	BqMbUIXFQC9u5AWEOS8MZUfxIobrTcnvdPGsCswuF/lOKlvPcB7Srf54
X-Gm-Gg: AZFdTZf0LmuHtGV6PB0bzxtLv9kXZqE0cCgIWi8YD9QOYGbpdjDWz1M9rm88c6YtY3S
	k3rpTM5XbfNMWMV16mkfcIyZhXNG1dBVoWNO1p6PJsjYJgaDqLjK5SHyK4jvpjM17KihKouLBUJ
	eZpu3I4xgLxVM35Clri0UqVzt6qjvj7th9aY/wnCA61mJ59h0MRtskVFwV8Ve2T0nJ1F/R0+Mi1
	mzF8l8Q4GjVZiDO00nBysXzilZjHzDyKcEWCuTpd/Plg+qgELTDREnjy7ns7v6h6rFggi2Ss2Mz
	0SW4IurykT7Ws79KqHB4/j9s4GbpummiECe5q8mgwJfTAqIKuq9Ca3G3Ffg/+raZ+5+QBNigQks
	aAyWxUKGQzaiB0QYwkXIPZch5m4/8x23mOO6WP/hlmsq5ablkXBntywktRT/NbIYwcHIRtubom0
	5epYb9Tl206tHK7AWchPCD/GZyN5uBh/vw0uJx1Ki58bBdj7n/Ahlaym2aIR7QJE3H402JeMmAt
	aig9F2xG3bnnzEma6s2EydNedEPKkFSF0mo9wkGhuLYQ3k2PUzekhV6PduV40roP+Iy9sYe+mpE
	+LuOS6/6Ih/5Fte85DySc1o45YqvEDUFEMQrpw==
X-Received: by 2002:a17:90a:d607:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b41c96129amr22845754a91.35.1796131988969;
        Tue, 01 Dec 2026 05:33:08 -0800 (PST)
Received: from localhost.localdomain ([211.76.56.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm38952879a91.17.2026.12.01.05.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:33:08 -0800 (PST)
From: Richard Li <r7568436@gmail.com>
To: devnull+git.younes.io@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	brendan.higgins@linux.dev,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	david@davidgow.net,
	gary@garyguo.net,
	git@younes.io,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	raemoar63@gmail.com,
	rust-for-linux@vger.kernel.org,
	skhan@linuxfoundation.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev
Subject: Re: [PATCH v2] rust: doctest: fix line numbers after crate-level attributes
Date: Tue,  1 Dec 2026 21:32:51 +0800
Message-ID: <20261201133251.4088946-1-r7568436@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261107-rust-doctest-line-fix-v2-1-a66528f0a7c3@younes.io>
References: <20261107-rust-doctest-line-fix-v2-1-a66528f0a7c3@younes.io>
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

Hi,

This is my first Tested-by contribution to Rust for Linux. I reproduced the issue and verified the fix on x86_64 using QEMU/KVM. Regression testing also passed with all 363 Rust doctests.

Tested-by: Richard Li <r7568436@gmail.com>

Thanks,
Richard Li
