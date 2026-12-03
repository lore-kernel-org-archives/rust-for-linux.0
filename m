Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289685;
	b=RJwURC7mqq4ljwsKF7DlqE5tF2/Cer6hCmnoK4huY2ST8b4J/nyM1CAQ8cVq19TBR02N
	 WJendCWnFT58q7ZpnNf/Z3xYXqDSjMeSLJdcfbyqa9a4lAHi6T5mz1dX1lWBieiGxZMys
	 attFd8WAX5misLObS/vbt3/kojUx3elk9fsdm2HvaOQ7Z0/OMyMEqvSEAfew/h23DVpUk
	 8XHtSbkyUS0CjawLPfGmYI2UUuzxI/+Muqx2KTXBMC+5DUGvrwwZjxa5eyDYFit7msVpw
	 +rVGKA/88nne9pZOhzQA8TxDg1chAS1ErFx9LkbbhknbkE26AJvDLfFnB2mEpiECGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1DTXJlUjhinBM8Z777+QYr3YfL6UXXD3ssanbsPJyQE=;
	b=N7uHOlCBcG5173RPEUE/Y3gtNC16aoEHD6IwC3GaLdKCfAaHJanTlAC12CMkSvmiWZxG
	 v+2Cr0Qacgg6Ld2WgCOzAtvvQkCYwn6YNMi1uFC8H32d0/2GFBtttQERafOSby67o6pDf
	 g3cyxSXytNOypBPZAc6tw7cmfXdWJ6qludivO42oGpk6N3RHUlyOf0/6Vrtl4/iYcFrhe
	 TZkpBV8aJ45UiSzUyy2YHuPKTb+/CUAVvSs1eKRBHhPMT3FC3BqlT9vO85NCJXph0Ld0G
	 NFeoXQoF6dMBuN0NauADWS71q/wHIn9WvYfnUE1TLx8nszLBaSd+MWLEZepjTM3A57Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ozWkZ4y/";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D88606A334
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 09:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D88606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozWkZ4y/
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso9780987b3a.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 01:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289684; x=1796894484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DTXJlUjhinBM8Z777+QYr3YfL6UXXD3ssanbsPJyQE=;
        b=ozWkZ4y/Q8K7YKYKm+DsvM/L4K5Wmzt96zDFfovDErzv/S3JnFZNnVoIs3peBfIyit
         DxdYOk5AKa0pNsRqfdxB8bCgmNhtcLxjIsi8jF9Ei5VyrIV8yL1xXbW3wZluljeO/fOS
         rIn4F7xBw9ItfRxQxiDO1Wz0eVn1SsX2lLyxQLtT0JfNyYghQ12cvG7dQ9THVXgXk0DE
         RYunvdBshhzc/49PLFj5OjaSwJX6XZTQtn9uUZ9MCh4H6oadp9EcEIQhZRX3JaMMiL8q
         wJGPk7DG0yAyixw/56nGs7fPcI1wz09/xuLkVP/Yf6sSkOhhBUj8Q+HTj63vlhty4esE
         YPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289684; x=1796894484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1DTXJlUjhinBM8Z777+QYr3YfL6UXXD3ssanbsPJyQE=;
        b=IT1lgQF5C1rDL5e4kF2s9hHm3jPOCvzeiu/A/tAbnkY1XXgblckVqcGk/qnv3Fvgc1
         UKuGzc6TKp9grJy3Ra+ulsoK9ETm9yycDR+2X/jtRld7M4yxy29DhrjzdkL/9wil0wkH
         NTMoZdRYKq1UjNA7O905AL6otLogL6StqRM6PRNeTdZQgNgX1Vk8N1x9f0rRNOwdq++a
         syvT/GIzIeIjp0Egsy+NMaQ/UwJZ7e6ks53llM9QhP23be2ShVkABWdNcD+q/jNkNT4T
         +YHRBmVSqXrfxoSnNysN6O2Wb5YoWb6aBbG9QVzETKwbdIAIvLlaDyHl4657k5gDXSPh
         kWlQ==
X-Forwarded-Encrypted: i=1; AL+hErE/NqSX3yARvkaZ9uE9NEQUeGGgiJP6TIBDTju7Vp5g1jDOoS/ZzEh8bTNmgLREH+/UN/7EGZ/z4ut/BLtVAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ojp2LmtO3xX4jLW6WtMKz+xKA14USPYsrNJ2eBqHKLF/vrRZU
	665WkmvdMH6ZyJW2ME3kKXlyh1WvjrosQ6biGjrl3iav36l4dwAp3dnMLRoI3biB
X-Gm-Gg: AZFdTZctcgwnGMaUVm2ZU3xp0zHPx/NyZXBs+n5yyShcDC+IYNg90xX8Rfv8Es3j+yI
	mX1E+ov8iAXsbYQYC7/EwHuSqvFaYgREMszNrn93mdzQuIpF+bxRqmrHWhARIF9c+KcbxtzG2Ne
	39GXG1G9JCVg0YIC4V4O//roDSiUldC0OKqWv4j6G54q/Os2RjkC3SvJEsO+7vPOV4ax75g3t7v
	4qnZHGZkJc392UGjSqwIJ0x9+VI23nG+Iymx898nz9tPFX2FMrW4ateyKCRB8Mfe2H8sClu5Ddm
	ur41FPResPs5R7EcuTdDhmqH+ogxgsAnncRUB8wwQ8l+QzlOjJqc36FR7YiScYpltRNsF8FpN4z
	Sx4UoYZ9tY7L/8Ajt5M9lzDUSancOuhKejn6yi2U6IZ5aZDuvH6bWLmlmuPNRLLqnbjPMI4KEMz
	d1mO15CuJejs6oNtSt5zCACVOXAhy6Bzvlxhm50m8W4Or6JuLrD+S/usdNyLoNZSyE1lQrPteua
	o7ZnSENVSCL1dquYyrzuj8HtlGJR0wvVLHlq+3OSvNKI3C6hlcFlXEPw83k++jKaJtZRdc2OMCl
	eLHo6zOxEZe+glT3OgmgfyfwVAmboRxMzg==
X-Received: by 2002:a05:6a21:3a41:b0:3fa:fbcc:edf8 with SMTP id adf61e73a8af0-401493a634dmr50657046637.2.1796289683588;
        Thu, 03 Dec 2026 01:21:23 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm11606321b3a.38.2026.12.03.01.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:21:23 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	FUJITA Tomonori <tomo@flapping.org>,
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
Subject: [PATCH v3 0/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Thu,  3 Dec 2026 17:20:59 +0800
Message-ID: <20261203092101.63850-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202080227.898512-1-yusq77@gmail.com>
References: <20261202080227.898512-1-yusq77@gmail.com>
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

Instant documents that its inner value stays in 0..=KTIME_MAX, but
Add/Sub<Delta> only enforced the lower bound under
CONFIG_RUST_OVERFLOW_CHECKS. With checks disabled the result could leave
that range, which later Instant-Instant subtraction assumes still holds.

This series keeps the existing panic behaviour with overflow checks
enabled, and otherwise saturates/clamps into range with a one-shot
warning. A follow-up patch adds KUnit coverage for the clamping paths.

Changes in v3:
- Rebased onto timekeeping-next (Instant is now Instant<C, Nsec>).
- Without overflow checks, also warn once when saturating to KTIME_MAX,
  not only when clamping a negative result (Tomonori).
- Add a second patch with KUnit tests for Instant +/- Delta clamping
  (Andreas, Miguel).

v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/

Franklin-Qi (2):
  rust: time: keep Instant invariant when adding/subtracting Delta
  rust: time: add KUnit tests for Instant Delta clamping

 rust/kernel/time.rs | 153 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 133 insertions(+), 20 deletions(-)

base-commit: 8ecc26b396a2b587088e8ffd4d4b77d878f1eb33
-- 
2.55.0
