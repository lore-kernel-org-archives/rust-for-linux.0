Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324539;
	b=ak1L/vJi5YTBaY8nSJ51CehzrzgTGhRRQ3RK2g/O43XvkpFGK0UmBHNlMbhV74uKlwPb
	 U/O7PorhqCIDL4FqgAJ7ULPG6BIF6hEVEQw+EeOBeEmhr6UQvyB//TP5blE+Y5Q/YkI9J
	 B9vv+OakicWDgzlcNLo/80gekvlP6AHZIKn7Y83a3TZpItyXr2JSCOTSxRGXeCSLsHWjU
	 gc4LHR7O6eAZYP96jkrR6yktk6OhKvROAKs8xLI2b6rtDFXpLnhEfgdUP1GGiAjWje0L7
	 D038gUZNNbXnz7UQiswBnv3HyiAoAWsVwiq/OKvwR5TJ3/hxncMzT/m+wEKiALdSwyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c1j2tVBhM9C3W+AJHx6ZVm8QjFpzYJZ2I2qz4vgqxjk=;
	b=Zume2D5TgbBRGe6bAvOmCFeoBGiqE4ie5XcFeDwgm0IcIHXXzT7+mgKczfmSWWdEDxtd
	 PO75zkalEOurncn4emDNFhS6gWSPRO0fFhixb535R9vyYerp83Q5gFb85j6rYtF+1FBlX
	 +17wgVgbkIk3ZXfCUr9VbeADlHlHPI+GElNf7Vd2cZN1liDP9NdbkljdWbKsVdrynXCsm
	 pnexgUJNFUizmkN+RZ+lROWq4Ou3WjO8HQq/aN6QAss9mWYLCS/mN58w+GAWKC9dkg7mP
	 xFpzN6EauQvUNGXz8QSZwbiTRtnIztDXK6Ee5Zi7V+YmpmSo88ErZiQ51ms/fdKPTsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDVKxkZw;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1521606A321
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 08:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1521606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDVKxkZw
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce12248de51so212261a12.0
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 00:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324538; x=1797929338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c1j2tVBhM9C3W+AJHx6ZVm8QjFpzYJZ2I2qz4vgqxjk=;
        b=xDVKxkZwJ+aVjmaffdIDc+v5sE1iSQ5uyVDkulYVvfkYFHQujyhJMINXf5YYip/Fns
         HQA4CYkPfYADOiYzlvOO3YVhARG52GcR5W+P3PzUv1fR7D9mLYtACYKX7ihyTniolvHP
         wRukD6w6Kcapw8Fb7LtYg7keimNaMpNf1jCGt1pZnGFBQaEQc40UWqLDm82K4vf0b6q+
         HpQjMCBy307SSVwwbjS9bPaXhzK+KldzjeyXVI+YtQl2zqRlDMKn/y8khzXCMlYf3Z7b
         MJAnwBkoAejcze5iR4vXH0bNKbQkXAT8IQRLEL3ramhQbjG1IRd/edcQvMVqCUKFCBP0
         f2cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324538; x=1797929338;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c1j2tVBhM9C3W+AJHx6ZVm8QjFpzYJZ2I2qz4vgqxjk=;
        b=uiTydNTZjGzzNCtMYLwfIpkJN1zdIawn2tI56P064Mp7OCt8ZkzN3pQiCU2yjMu4Hk
         E/lXdrN37mco2D9KYA1O9y+L5W+oRysxCoGfQ6tRH+MbC3/HL+iFmhYwm5oRHMIdxX3n
         Z9XTxe75+VeFgryBYkSpr9Q2M74JvScE41PQAjjhB5dO/erIadx3DV3BO+jOjoFAIJaR
         xQTDPBLcfFftQhH8mF1X/3+likt1ULKgsXEd2ShuTMeXfU8sKJltVofSy+YTidqWGQf2
         uW0yJQWpAwh2tX13bUpE0Tc1K7C1DK7WtJd6X+pJDzcWZhaC8WWcIcjdlF/X+aOB+oZ5
         1Daw==
X-Forwarded-Encrypted: i=1; AL+hErEKNVSgkYxk4cFBZKUZCsNCCBJXbi20b+61/I795G4jrmvuM7xlrZgXmKYgQTW3uxCuwoq6ReQ+AGEhqAYGpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlvoLH/gCb3gdG1p1PB2u88gV9saGFM0ZD2NjPorzs7IMY67kC
	MRVLbskt4mv4kwESHC2agV0kbCLtCCSpQh2dWIms8kxmsJRYjbpA6fNE
X-Gm-Gg: AZFdTZcjEV72nXEZcq9gPcsNtXer8E7w/0KOqCpzRW6nVrqVroODNFeE0Wl3gtGI562
	l1/6+tehIhQtiKa7/6dfT8whOU0Kj7FfHTb4H7S1LxCTI1ZcjE9k1+e6BR3UU4fVjRWIYR6eq62
	SlyHwp51krLpymfGcqUb7hHYR4RwjWcV1JoVgha0cq/Yz9sXeoN/aZM3muUbEgBK2RzViEmZA0B
	hk19Kbq5S9z5EKPX1puGeJMqNbdCSExqeZ2Pf4TTNLwdybSwhZXwc/cX7sihoPBK7t2DRJDienW
	0d4rm3U/6OIbm2OivhXvijbNBYtOhv9nAcAUITzVElPeI0Lqm5/v8wWCLrldTUko2YGoWn6YdTf
	okn+MwSPztmLfFk/AKvsGP2eVwapE1XFlJFAHCUYvg6CWX8FzGfjztJDWFm4yRO0UfBWTSvY46d
	4Y26hsfOnxd20T1nCa9XMh+JT9Jn9+0QPqXp9x2KRLVfRwBKRNHhv84PT9R0noSYg95j7airebg
	Yx4z1Wq0F7ue6vBe++eRJs492St8GgyQ6zWpbL2lwvYv4Dd6CioANPYFpkPcfy1aJdXD7z3ZzO6
	DqTx5bJM/pS70SJblU8Vz6ZOXMCGbZw2S63apgWUfcNsDzDLvCnZpLbMbFs=
X-Received: by 2002:a17:90b:57c8:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b8e9fd894bmr6709005a91.20.1797324538145;
        Tue, 15 Dec 2026 00:48:58 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm2497460a91.4.2026.12.15.00.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:48:57 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH v6 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue, 15 Dec 2026 16:48:38 +0800
Message-ID: <cover.1797301594.git.yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Franklin-Qi <yusq77@gmail.com>

Hi Andreas, Miguel, Tomonori,

This is v6 of the Instant + Delta invariant series.

v5: https://lore.kernel.org/rust-for-linux/20261208075225.10280-1-yusq77@gmail.com/
v4: https://lore.kernel.org/rust-for-linux/20261204083408.229840-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-1-yusq77@gmail.com/

Changes in v6:
- Add #[track_caller] on Instant±Delta add()/sub() so overflow panics
  report the call site, not only from_checked() (Tomonori on v5 1/2).
- Format/send the series with --thread=shallow so 1/2 and 2/2 stay
  In-Reply-To the cover letter (Andreas on v5 0/2).

Tested:
- LLVM=1 rust/kernel.o with CONFIG_RUST_OVERFLOW_CHECKS=n and =y.

Shuoqi Yu

Shuoqi Yu (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 132 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 108 insertions(+), 24 deletions(-)

-- 
2.55.0

