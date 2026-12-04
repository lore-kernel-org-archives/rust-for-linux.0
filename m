Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373272;
	b=GcvlU1COaarHkFo+qyqXQ9jScNBluzHxT+5BPNU/6+c/4JZ1M3yhz1wNvXNUeba9bEr+
	 9LReGpt/79S3hBgMapMtI/QhFh0Qi28+wRgJ1bYjGEeNge/37PamhGhSi9HcD6tgebpCh
	 uVm0yuSVzSvazg+yyG+qnabzQCS4vqV8VS9v8rYGf3ptg5UhhicFBxVkcsdjnXAlnwbMU
	 f50J/1zjl6fhbiQWnWdr5ntcybe63RBV6Vife1qSZ9GZz6A+nKl+Test7X0dRkv+1yKPa
	 sJyuiwXVNlX6E6FE+o/5yxXReFC8xwYtNithEFrbqVbpeDlBBeIFcMwc8X9ea6OxNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EhE9HnkPmXgVynZPE7pWRNC5zyUOy8SrDl1C4CEHZzo=;
	b=qkk2gdLP1fWJKbh/W7s4sA9LQLkGgr7JfV77ZILRoFG8D3gp0u2iQNnOejINYhrPRzKr
	 O2KzM5jeYrYEllYl9HiaG2jPs+BhyTw/9V481EG2vQzJy1KPJU2Q1wd9Bcb7g2CN+sWX4
	 pn+KfJxyyYB8hbOxFCByaYWfh1Z5ADdSJ4c3+Dor2CK41zXsQuO9sK86SHVZhnJ5rycaI
	 nbuz5xa7bcanhnvfRq2j45CShvgcpVWpJYbCx7S5ZYp+zsd3bdyaiX59hwWcKtX+DXfps
	 bOsHk6CX9HuDK0P/4Pat+YcWSc5EOpb7kN/e44tJGX0uTdvMO2r8gNOrfQmrpBQq/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTJ1hjHl;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0037F606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 08:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0037F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTJ1hjHl
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso299299a91.2
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 00:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373271; x=1796978071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EhE9HnkPmXgVynZPE7pWRNC5zyUOy8SrDl1C4CEHZzo=;
        b=HTJ1hjHlHl89GoWGOLzvxqfoopbEGQWjjG0shsbzZ/gm/31yLK+jANXXLYUC50kgTt
         IbGhaozweyQUFu9PnXKwVLi907lIgvD1N2FVrNYJvWdf1iihemNUkU2i89iJ6MXBRI9M
         ruQbR486YhSFhfZHfGe/YGrIWXIRZW+3BB1vJVqNaMmqfjpN743ji4YK+AEf/iCTnBbf
         sJM9L2OmDgO96Zf30PYNr4/hnIggKr2yf0vS8ogp3ttBGZE7P5TJ/zj99ijVYHgG4lDG
         U2ryvFAT/UHkf3rAJxdWMViQatUICTeNt2fEUmAlXTQzRnm6xgw0x4FFe3W4GTi3uzen
         C4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373271; x=1796978071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhE9HnkPmXgVynZPE7pWRNC5zyUOy8SrDl1C4CEHZzo=;
        b=Mlm7facAODIRfccmhUVhL+U9B7iFPXNs8MrvcPrNvgvRGH4dAPEPCYzL1EWieD5IKM
         k4CuTPPdC5umUYkNneuQr+dwCEg3u+u9FzVOwkX1QfOl0W7bWTMrvJQC8P+l1Y1knUyP
         D7u/mRkjX3WwjPgRcyiCWkQsH/03toVaIpyxQwWY3AzPrYAP8vwIy4jP6qze8bPfc8mB
         5nCW1RojbnIx2O0ttyiFj9X94y97oHl+zJmi2H6k2XUt1TESAlOCD0bhe5XG+ZRQHQ4A
         MLQX2IyPoZu9BSeeNI34phyDNHVX7HfiPLVc0wGmL8mOMdA6WIPRc5Qt+7K33u71irXQ
         b6CA==
X-Forwarded-Encrypted: i=1; AL+hErEyHv/wBfzGSFYQkLlpTElkMk56kXWfl2Q0BO2v6rZ6aI8SwA115m6syk8s626m7Fho/Q4RBG8onMf5ho9uLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fYDBW2Lub1SHhgQiFd0vYXtsWPPPxtxuA2nMM5C0D6ciIp9Lo
	kQrWcwFDIqkIfymGgHYkXlMfJbxxPVuUBWMJJZBk13ikYuovIqZvlQHi
X-Gm-Gg: AZFdTZcGBOXf012AmvMcF2fKGLih0tZBHNveqBBHYD+xzAZPdza08J7z9RNbJmZ505u
	j0C/06fcsUCAE23eH1OPqOTePO860dT5U5LXJ2kC8vqVPPM0MGDWbZ7bfXyUiu0Zb5HWngE9PrK
	7+YKFGEuKdzy/PPwAG8CB0HCnkysxMBC3L2qsffNwibJ4WL5Rjvb9tKEgCGv5dqXmRpEVrc+Qub
	Af5CYz4KFuMuB7ssRO8VkTWyQPFJjenqZi4Ki8fy2MfmQWHnkg4lWvfe3ccE1cCyuR3GWHZ6aHP
	IkLhqXZ2NMbLr9vkSHFGn4+0Q9KC6pQQHQzgk6vUdPtObgykoXqzwd0m1xVORJ4HqTRLR8aFIDq
	qkUEzyXqRjCj++pxBGRlCa791k/CcqBnBe6sLwLkKfQC2wZOSNYkzF3imJlPdaPWlEPmJxS4SbD
	3rc2SJkAywnC3apgH5ZoZdXWbxGXJIfBW9suo4JifDpAsEE9YIaQinRDQH2P+lxWu+zPgkTb/fS
	G3P+/ynYtuZnr+pJHwzNjpzZhp8NTb0TlseOqz1LLS5EEPWcoMN2h5RZ27eGaEUyCNfZP6skLr9
	vnTkR6JoDW66fU7iY6LPeod9slgZkaI2cdLAEw==
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr1151020a91.10.1796373270989;
        Fri, 04 Dec 2026 00:34:30 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de13b6c3sm1228586a91.0.2026.12.04.00.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:34:30 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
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
Subject: [PATCH v4 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Fri,  4 Dec 2026 16:34:06 +0800
Message-ID: <20261204083408.229840-1-yusq77@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Andreas, Miguel,

This is v4 of the Instant + Delta invariant series.

v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-1-yusq77@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/

Changes in v4:
- Address Miguel's review of v3 2/2: restore Instant::from_ktime() with
  debug_assert!(ktime >= 0), and build the KUnit Instant fixtures through
  that constructor instead of writing the private fields directly.
- Add static_assert!(bindings::ktime_t::MAX == i64::MAX) in from_ktime().
  bindings::KTIME_MAX is not exported by bindgen today; ktime_t is s64 and
  KTIME_MAX is documented as i64::MAX, so this is the same upper-bound
  guarantee Miguel asked for.
- from_ktime() is only used by the time KUnit tests at the moment, so it
  carries expect(dead_code) when CONFIG_RUST_TIME_KUNIT_TEST is off (it was
  previously removed after HrTimer::expires() went away).

1/2 is unchanged from v3. 2/2 picks up the constructor change above.

Tested:
- CONFIG_RUST_OVERFLOW_CHECKS=n, CONFIG_RUST_TIME_KUNIT_TEST=y:
  rust_kernel_time: pass:12 fail:0 (includes the Instant clamp cases; one
  expected "clamping" warning on the above-KTIME_MAX path).

Franklin-Qi

Franklin-Qi (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 176 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 156 insertions(+), 20 deletions(-)

-- 
2.55.0

