Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493917;
	b=aCp/6Q1KdrKl8JkyRF/ZSN705bVSHomrE2bNIMhyYlLYY+52w40DSRB586I4HM78ZvPE
	 eOVgF5bnFZEpN3Ur7VAo+UlJyNPQRbd4pn/Qigx5M0GSmWzmJFk449SWa0PpuqmA5GCIi
	 G2KAn/dkRINtI+F+fiJ95+PfyOZNIMKHQvHspGCOWw+Ztl0oQ49mXMC8EDgRVffsX2H5F
	 ysCT8hB3gsLE56Rzkc9uzCC51EdVNIL/ItOHhE42QUA+a2hcTgMz+xjXSsqY8+5hFPMRA
	 596NMHUs7OmGPl8ZMfwSlqRq5fB6J2VY65wXlhB1jN8zkbcCT42nEqkxgn1sEkn4hog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
	b=HblcVAtXWZZlZ8catwqQ4rNCleoXbNmZGKOi5G1Gpqq/5ma5sHY3vG+xRJLguf5epwGT
	 /5JdFisT8c+z+irBZV1nMgkDauT3WrsMN1PIw9QGI6RuAMbf3P06vd9veIq+1hT0t7NUW
	 O4xW1ZEKwB9bZaLJ9zCvEXJyIsFrAbS7GZBKcTeQdjXODTvsmavg448WiANYPoJR3JZJo
	 eoMylg+RQoZ/KTGAg14VR2/sOpbfRmKg0yv0NCAGDOY+YmEhp434QasgEm4lXgzdNikwV
	 eNW2DLMx+uoTYoUP7qTAp7r8Umse2Il6QoC0k9rfa2PKizAjSMLPpBAfia1WiWA+pwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbNMiFHf;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80E3606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbNMiFHf
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so328638b3a.2
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493915; x=1798098715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
        b=CbNMiFHfuBGAP5tJ1e++YtlKIu9YCWIpMPQAX+VSDAyGlRu7Rdz3IWZ1EtujJATPzk
         FuWkv9Yy1Lhc1uxfMkrLG37VrWN98XettsTt7EMX3D9sS9hOET+3AMb8C/jTVQk0f3pm
         AFlCOMcSrTK9uIWg1vAVzqd/6EA0XVWHXRd2SFHVvsIgt/UQmV+pjtHrgwRxONu4jh3m
         DtgJIjG6OAih+ptZjR6N4XS/5bKB6LvU0vHKshDbLzUFlWizqF5SecHRr8ty9PkA97ue
         VHP7CpltU33H0pAogFan0XTP50WjwIf/OCWpdsTYG3KGowEa4jBV6D438R1UHagnIgvf
         5h4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493915; x=1798098715;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
        b=atNpGjjevTmS0o3EEALsyFZ2XeVxAoPTn0qXVQhOU6ccNDVFMpzJ0i5gGdgQzcRDDu
         dJ4SkQzC1Ez6blwK2X6K0ygSr7JnHtfxQqiqPrdFRFVf4ZIjeEHhJBLcYSnExFbWtM6t
         CeOF88KbYBivHiZ25ZrGeMYkRRMnfMScJvCZYaDPli597mwL2PuVLiD4I6Gset5olJYD
         MRgUFmDPZ8vFZ3NIKFFFYrPsH3IeSB05uS+4Eec46Ej480YIGvourTiz11CBw2+P+Adt
         KLu6BMmsETwChYD0up94XCOS020/4JivgEOJbqYIACklHYEDKPPE0u5Zhja/yRMo++I9
         8LUQ==
X-Forwarded-Encrypted: i=1; AL+hErH/bDxmUNxU1XctdQqFJbS3HVNVl81/jVlDbuduN69mro+ojVFz2/+seUhS3KZTm4dlWeK1s1WB/p6MBRDT7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVGVPWlJBDI/IUhmivUCKrHeMKB+/jUD3XCQYpX+OwR4Mt700k
	GEc1Kc28LfS6J0/qrJtt5Cz47XMsynV400VqwpVAhtO2xQzIq1Dqkdmi
X-Gm-Gg: AZFdTZcmlykMSbPssyKQuXpb+0mu6FyP14w7azxZjzRaicAsl8MKxz23CADw6eMccLW
	SEDOdhUNNUIxhRDlVsFAjOnfo/br889x91Ylk2v9rIfj5dXWLNjx3ugoJ63qp8LVyX9taomV8tI
	RLq6Zx5smASGG3vjcRzxex+h+r4MwP/GdOH3YL6pqpUcZXobXrbw4dE7lOg19kCnYrYgnwApmyH
	Ux/6tu0rZbvDmEvulVSPddYSVY0wFWPYTEF5pVevxNIfVmjw4Aio9DzI7wHN5qSZRS5oEahmHFI
	Pec2l8BgtXFHcFSevf2zF5VT2UPEQO2Zq9WmkMAO9H+UGQTJXBJbWfgBtEGGZR2mSf+pd3jncii
	ZfJJlmiMNeCYQ6y2jYE6H/4/do6HuyUAVAnR5WYraLXxHr3+OLbgqjY0hkNwkXttf33B2hUgL+/
	KfaPZxvrozGwx5AqbOriaFZYYrxsmbAklqnBOdxO3VcboZqA9gSHux20q9WoxURzA1mZ/zgR3es
	mNqvZHQu1NIzW0Gy0jk16fwnjVEGaFDoFCg9TBaJbGqYp+8lo9xGlLnaQJRFT3EWOY6XcvD1ON+
	En8isH1/g7eWE5HGf5rMwcX7Oz9WQGj7ZSIKEw/I22P6332mve/IU/dpoxFMjO5oYrkd2JX4LeW
	S62Ki+woIoatPxEt4FeTzAFKnueUTW+jINn3VawpRbBinyTZB
X-Received: by 2002:a05:6a00:a257:b0:8e0:5374:19a7 with SMTP id d2e1a72fcca58-8f210f22944mr762130b3a.13.1797493914803;
        Wed, 16 Dec 2026 23:51:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:51:54 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 0/3] drm/tyr: configure DMA segments and synchronize firmware buffers
Date: Thu, 17 Dec 2026 15:51:26 +0800
Message-ID: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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
X-Change-ID: 20261217-batch4-work-d702039ac7b1
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Configure the DMA segment limit during probe, add scatterlist ownership
synchronization wrappers, and use them while filling firmware sections.
The firmware path transfers ownership to the CPU before writing section
bytes and back to the device before starting the MCU, using the same
bidirectional direction as the shmem DMA mapping.

This series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. Compile checks accepted explicit unsafe calls
and rejected calls from a safe context. The final exported patch emails
pass git am --whitespace=error on a clean base.

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 33 +++++++++++++++++++++++++++++++++
 4 files changed, 66 insertions(+), 1 deletion(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

