Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499919;
	b=3YbefLjEONJ7d/AIgSKE5zdz1uCLipOVMZYWtxKtuVp+YD3pNeRmSlV8RYLN2felluF5
	 M2kl1oGYw6P/uolJiLphVjM9eoy2mQkH6sLlRRWgenrvcdc6DihFTJmfE9z1qZdfay7Vo
	 e0845N4zF5GT/e1rvn/1EHBmUT0BqA0MTxjRylVSCK/kyMEl6k/Eky0ReZGcNsQTT81gU
	 CqWqCzDOo9jnw4/AnlUiyTot4EUDa8b7i4TIGXoEuCuv239KXz2nTIUMeol8pN8FwObOE
	 Y281f9qvqYoQX65R7RoZenNGD5GeAqypi5WMJ0RzdWKjfSZ5UzgCSIJWJ4GYvc5cyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
	b=gPAvo81WhxtyN92wiIRzQSpwfCqJnXznRzsyShEsuQ853yCcrkWHlzenKjexVrVOiYCA
	 Ds8UG4uijmLYwWsDVtyHAOgYwTWfeuZNG9joEWTeZZES4kHlpfovx3ytQewZDtLc5i7aJ
	 chy4sazjZZfodvqGqQIV5R5hDJm0JHzJnaA2jwQDVQR2BzCWxyo2scCKJ6qyts1J0jfLP
	 YwJb/YoiAtFiZyGO1Md0mxBIWWnZ1DGd/L5uxVC0ZS6KIR0fvwAUgW13H7/EizePbtKEs
	 4nPbkjMD1IdkEYf7dnVsdQ42Uip83U22x0RPFHuF9uIPXisVLPTh2gWTb7CzruCYh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/8J/Fhl";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CF6606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 09:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CF6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/8J/Fhl
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f53bb01f69so3411745ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 01:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499917; x=1798104717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=s/8J/FhlAd/54enFDQlEXxqTSN2BS+q3ALOj+3qkC+RpW4wnhmkVDc0yk31ST/LaVG
         ISjwtGkwL4+gA/npaOTjyIjlY0ZOZujrPD1pZZ2rWfxQQ3pgDGZmeg01rDgHAclUYV9K
         rM9eDHyGZ8jtC3LwxoC2a8mbeJzl+2liGSBIKcBRfNjuASuYpIdYOXnq7iGg+Eie+ly3
         K0dFSNVkZ3KF+mvrRNqj5EZ7v0vsIxaqQgZCLsX9uxhp9lYOFx4jHMcMmn36agQRo+4E
         kdUlYqm5XBYWARKHgDVn0zYLwrl8P64H3ABgHdl+nGBwv5tlBdVkr2lCrHu1tEluaxzW
         UdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499917; x=1798104717;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=d0XB8mMa5eDRjWzpJzKKGlXDpY1qzm18QR/qy+bfuZKmRL3WQshDxghUlHOV5RJT1J
         MNgdAFI+DmKt9tqjATruxIqoF5xBuTJ2gxpDkGgRQN7y8/p9UoXGcggRMSOiGcePw2bC
         xj255oYldmU7NpARYsjPWlkHDGXkwwzOVJwigfHb5mPYQrz9f9iGTPwkyiGWp4w/fE5t
         IBqMwaLf8HIno/f/zfpKTjIWUWw2JgaNwEKqFqR5kSYjnKS9Bd93REeb0Hmi2hjDsVN4
         ZYQpLuwRlsfinwL/f+IqQgLHu68p+dTJsbp+Jo9QpAuOqg1nJLF1P1II71E7/foQA1vH
         sh0w==
X-Forwarded-Encrypted: i=1; AL+hErEZnERipIEB+5sTP0eGIF4Ecq+OTsPXXJH8Ze7n8uEQwYItoprDHt73s7HgxE6TCjnUOwDNqwGBZjJmmm7MPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGH/jhTRXrGYEe/7nd05iBXFTxgphVXcgvFvF4km77MkSC4gUN0
	DDtB6DiX5+NfpL8AiyJoZvDGl009mMcYiZ05b87ah1JuOyGWLx3uvMui
X-Gm-Gg: AZFdTZe72er0wFtuspyIIl7YG+MMuoo/UsuJgplyXkIUgo6ZZWUmjR++B0zenQ46SfY
	EQtHf2ymftskzJLBegIIJWjkjL7iw8XOsQCZ/GKz9akkH/40H07BDSdqW5TE4jN5hYQZjG8O0sJ
	O9VwGfFDKy0Pf8ayDpkf5NdBEfa62N6KKpYrJKwASru1t4adFkD4Dnv5CPhqRCoSuMFor0eN14z
	XXjkslzI/dltY7HaCODOdG+u/obnsgMn1XPR9yHKzj4y0XaxlZxnR6m+KrDe6aCpFAmu4BXPmXe
	MIQrcH7++MjudXLEZGdEyocQN2v6qG+cc3RmHnu0TTsF3rFQ8NxuYjCrLX6UiIa6oV0k32ngoAP
	jVSSZsXTnMUNK/vnnNb7Z+MdVNVMpPxQJaA64gJM+loXyLBjeMa5XAftoL/zDgexegVoHWUnHME
	nB5EJeKClrhlrGaO7MxjXaCtXFmBQRTIBlMHPuBOrXHxJ5d0H1F+2P3RuMuJR7tsarpp/UVBerV
	cMEalL/L8lJ4BatantGVvSXh3oNj65VdB3sI7HR05juSrm5osoCeXR/Wm8ndplFPlElQ3Zda4Yy
	hXFtLf0T1C+MkEmtgh5ae2UdkTm2siwR0aiBiHbee/9yyBNgF7H+oakaYheBYWLu7WO1+OU9tdF
	5pPRJZwdI4JflvmOcC9zs7J1N9+URwbqYWuZeI3rdicMjjgk=
X-Received: by 2002:a17:902:e889:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f548a007d0mr13883035ad.21.1797499916843;
        Thu, 17 Dec 2026 01:31:56 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:31:55 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>,
	linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 17:31:36 +0800
Message-ID: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Keep each started channel's latched polarity consistent between waveform
rounding and register writes. Handle constant levels and disable without
changing that polarity, and recognize retained configuration at probe.
Choose a new channel's initial polarity from the rounded cycle counts.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/pwm/pwm_th1520.o. Source-derived host tests cover six-channel
constant levels, disable and restart, nonaligned inverse waveforms,
rebind state and 1,098,240 rounding inputs. Three negative controls detect
regressions in polarity selection, disable writes and constant levels.
The exported patch emails pass git am --whitespace=error on a clean base.

Changes in v2:
- Honor the latched polarity during waveform rounding, including constant
  levels, and report unavoidable offset rounding up.
- Track logical enable state independently of the first-phase register.
- Keep START out of disable updates and seed rebind state from retained
  channel configuration.
- Exclude full-duty and saturated counts from initial inverted selection.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-aace55174d80@gmail.com/

---
Shengqiang Zeng (2):
      pwm: th1520: preserve latched polarity when rounding waveforms
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 114 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 92 insertions(+), 22 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

