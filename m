Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289661;
	b=JPRdgOiRDsXz/wgbwI8ou0MaVyYv9gtYUCF5En9nydgWoj/FgHGA+6ouHTRC693Gun31
	 EhMmnaeVgcmovaHK5SAT7XD8tCH2wh3edQTQSCL5mGICUBGYxdThD608qQu1ZkimGK5xC
	 ECFLcn0G4PwVDtNgGac+80RxUnGjOPInswm8Mm7J/wbAwv3rD1dWpgc71qGf4Q/r1gf76
	 UdAz6wiWAuh5/GeLVqTj2R9upsqItcMygHJdt6q18nzyFUwTvwp0v/2QgtIeLjdQbt+1W
	 4VQ0Q+WZKy9to1b8B/7umZMHQfcmHONv1HhNP67wWbGxbRdHV/uQZ0y3RaF0Uayrrww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o46PwPNTcwqneRhb0Jbyv+H0z1mUBLgpnEOpKxWaqmA=;
	b=DlSICIcW6a14EHTVwkFGsSNJ/onw31bbGdw7HbyTA0ZLkfuJI1W0QcMTdE7us7ouGg8l
	 KNF+M5WTK5zJ0tmjXvrhtMrZ/92+szs/TtBDy2J1V06uj4BOB4E5C0CNlLaP5DCaWnQ+F
	 RF6PMYnXM9H6HxOrfK2keuLNvcqRLPV6Mwgk4e8e3LjxttU3MiiAr22NpIet0Pke66ic6
	 iuM2GFSG2K41fxvJ7bFlC947djWI+DxYAVQg5jFERbVD2c7uWGpFvsKiGmEGQ8CSe5jzZ
	 M34Lsbz0uKS83kW+QmILPBrlkSFWYaRod/mUBGZGFwFWeGXgjaTp0xHrdKvxg8m/xzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y40Alyeu;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C60606A32D
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 09:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C60606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y40Alyeu
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04ad2c46dso83590385ad.2
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 01:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289661; x=1796894461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o46PwPNTcwqneRhb0Jbyv+H0z1mUBLgpnEOpKxWaqmA=;
        b=y40AlyeuZ1ZaqJJcm9p2P6cooBxD01cwnFqweLKGtncp10TTFq8QSJWp2LiYw9AfDi
         UNd6cBiApYLFYUKnB6Eko0F0p890IrBcOhN4qgd2KoBAXGRWG8nevBesQnYMqpXMQIxz
         fWURDOx31LwdqmmAZAkZm5DVMEhupndXUxSHEGivbhZBv3zlMvh0cDThk6KB7YsUgazf
         dsrmviikdjwn1Fu/43BZKPgXPone0LCdWHDQtEqP91bWtWBsnpt0n46K+XWfPyiV0zPq
         ehrTooUqjQzKd0fI5/wkQRwHvioWtCeujXqxwG1GruSrgQVWnDCnRia6DqVThA4FBnkI
         4Iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289661; x=1796894461;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o46PwPNTcwqneRhb0Jbyv+H0z1mUBLgpnEOpKxWaqmA=;
        b=y8PhE1e5Qjgfk7pligjd/39zk2CLJb7IoSYrBNCi9k0F0Jk7YC0aN/frTkAuNXBjxu
         /ZLlCmEKofdV7pzoj4TJXlRtFmMLBkxLr2YFdZWJ96z2/y3f9Y6kqUe2hHh1CyBBjuCh
         c7PCaYHhksmhr86N7hebxk5sVSz7Ur5K5SE3I1VDDx0dTFwEo8Wk00I1o4UH/XjqT8Q0
         rJbl+fxcwbXSo7qDRpWFpPBxmElT87M68Aeb5lZkuTDIInqwjPk1kpZKe+jOKby7yzug
         7t0lG2KKWwGMtUy4lQ1Vhwy9CtVKVqjJ5FfjCZNPza2JTPNWo13n+nq/OV+EAtp21Zyn
         9IPA==
X-Forwarded-Encrypted: i=1; AL+hErFOdDe6Mq71mzSZsHACfiiCoQDUrYswBi1lcxQuhJA2mXuUo7cUdV/vlTSjjuD5M2/hQCsT6Inf3lDk79Px3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OPstCXprfUTDMvmwfhwDmlK3bbxHIyE8Wuwd0nDk/NcFntGhe
	sZxddCFDlSZVn80LUuaxk5q2agjPZJ7qIPs7J+94ZE/7K2p7HobcyfTU
X-Gm-Gg: AZFdTZc1EsI2r1/KnrzplDQ2UHIUbaOQUpDY649d8a78rgCdA5ZYKpufcVF9yWfgUNk
	UhQAXik0kk4FiG1ABqLRfDdjeI7eGKpKqGHPHKhyrmZhm9/lsk+OFcu0bD2SsdNctQeJLllOuBD
	uHAVefi1zjgLwBuTxaWKtniTACptWgx+c1iLgyYKMFeC2J/48Oq9SQso0bLz4qdkkfWm46+rQJH
	5s9A45WIm4hYxOqLI+79R7nMDHGtwQkh4ZkF1xJo4WVeep3r9adBS24qU0yJ7W4oZCzhkRqdtMn
	+nx8xGb+VXR88G0upFH1I9ldMnbnVlBzU+t+VTq5VM1lSJXvbIKLM29dL3tG/nXED4d/BkRWona
	KSS3TY11Y7ql5mAiTNU6D+Ydl+6teS0S3i7Le/5WuP6DhXDjkZWuHMwINb0nIUnn7e2H+Gbp1Dm
	6aNnTfCqZLoFpd5qmwsO2UcWXlGlZX1MEv+I7C18QzY517LS0kxVPIY17KoWVwHuV73GKXvTtUl
	MlgR0Y8XxgCak7TQj7RW6QzwqWGK4Fe5nVPwXdHXtYNDDcuaROCGxHyLmZUYvPzuW7mQAJNIz8o
	regrMpvrhiJwgQfYeYfWk11tpUDQHMn4sw==
X-Received: by 2002:a17:90b:17cd:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b41c95f65fmr41999980a91.56.1796289660508;
        Thu, 03 Dec 2026 01:21:00 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm3513114a91.8.2026.12.03.01.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:21:00 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Alice Ryhl <aliceryhl@google.com>,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: Re: [PATCH] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Thu,  3 Dec 2026 17:20:45 +0800
Message-ID: <20261203092045.63833-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <878q27sq87.fsf@t14s.mail-host-address-is-not-set>
References: <179610727734.137620.3884652165779521586@gmail.com> <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set> <20261202080306.898547-1-yusq77@gmail.com> <878q27sq87.fsf@t14s.mail-host-address-is-not-set> <CANiq72=0rcnaxkyzpvQfMbjdcEvhOK+a1jntQ16_gBwVm8DSbw@mail.gmail.com> <CANiq72n9phW+=oCoLa+y23xUhmy9WR2zYOKoOaKgXne4kBxM4w@mail.gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Andreas, Miguel,

Thanks for the suggestion to add tests.

In v3 I am sending a second patch with KUnit tests for the in-range cases
and for the clamping paths under CONFIG_RUST_OVERFLOW_CHECKS=n. Panic
coverage can wait for should_panic support.

Best regards,
Franklin
