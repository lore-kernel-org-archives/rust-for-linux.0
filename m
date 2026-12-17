Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493982;
	b=qiRp5CkudaH2Z1lmCuCnP7L3u0zt23xADv1anNkc6k3cvzAa84z9brTL9Es5GHmsU59w
	 XZ4jGzglkgc3w4FBjm2RxWUvNBN38KD3nVoof3v4BQOafrtEfH4kER2haFpvi25U3Lyqe
	 3GpoEkSqpJFrf0GpBO47OsQHGuWayRqqsKbkGczbuTKN/xs8/1yNI7Bv2bQWvnCDAxAjr
	 gQrbjRTkp+a9f2L/YKfbbjZU7i9pztY8Xy2u/KrrgKzzR0i7M/HlU/iq8C2XLtiehbsnx
	 qr0FvXk0hcnSCGsOEvbpILrVO4YdQTLQFKU+646SpHswH9VZjc16abfhqIq8MGPBPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
	b=Ss0nruztWQNvTL54bxoMLl6+OlLBXbDHQOWxXaMYle1dsLU9iEbYvhSU1X8V+tmLTqks
	 lXTOh1FIgrJQDXk+iUhXsLj/jrj6y3r1cIrwxgiXwnFXodBD6bReQ0ys1UyR8h4J+MptX
	 UzqjCqAnRvcWavrTHA6Yh7L2YggGerrg+GQyBwh24/ioSWSfarbZGhGhEgLrTvkYM+YDt
	 JGC/DOjWJeppXCLJ55wgkCEYK6bs4+jx9GunQnxz2D/5DtM21NfeumKkcx9Fz7OReENcb
	 p1X5/telsCX0agFF8HJH2XAdqK8TG2N6gVeXSiL5LR+UtQP+han/ZS5bx2j42kr1/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV31fKEa;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9C8606A33E
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9C8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV31fKEa
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so300903a91.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493980; x=1798098780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
        b=BV31fKEaEuPnB07S9qu1LRbTuQzDYQGgR695NUMfwsbaFUoEOt9VR6qdswH33webA1
         nMNTEpw4SLkHUEj0z+7XN+0h3n4gOb6Ov5q6uANscIG1CCyy4l+/WwMOY5zWL5wR1b0T
         Byq98jIgyUik2mJF+RS+S+55b5CPfhR36KlHW/b3K3m8R4X6hoG4z/mpAaayZQ3hQDeI
         RWuMMNzVVQwm1VgIP6c9oU/wdOX/p0xCp8Hozy2l1vTQTqDNTqeHlfFGSo856hShDhMs
         5C9ab7SH7xZiNtubg193GRuAF0yW+CgSOHywVkdkCnTp1msijtZl87qcax6wV723buDR
         GsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493980; x=1798098780;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
        b=haI+JRvHUW5ezFKGzF1x6x8DIihOwwS7Uikkl5nIhw6jWkja4f3wUqnKw0e1oYTYQp
         n8mFVbyJKiic62dR5VknIAH0Qua0Dr0AVLHZiAjoFdkGq98CegQups6z8uV6/pPKrz/U
         bh0X8feWfrtPFeZdGE0nFsjV6xJNNL+jKBZaO3dFG5TvYvbtiOARMt14AeBKmHXap0jR
         cIhPgpwAc9XbCAGQB3IUMqe1TEtMIFLZ0kD4GGS5HzVcQ0MqJGjgtq2oPK4gtUuHM2Y9
         CpBC5d1FtqxcGETm4ElDwVFLpWf6DCs3L0d4lzmGTGpmdzK8HgOCLCwc6BenUX6HEX9w
         LWfw==
X-Forwarded-Encrypted: i=1; AL+hErF0b/eTVEO1v9329A9EoOPmrBa4X2sEDgpWhLiOtlhoJICeloqx6kdAhBruMiqqvOMsrwP4UUll0QH3mnNCEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGel73IQvDL+hji9rX7YOm9jrnY8E5h+IsbBzhG0xZOzEkLoyH
	VjwnE27PXW96Ydvex7NT+PUtC/h09BzaiMvH9Lm4Ca1QoOTSvZ9Zvq6P
X-Gm-Gg: AZFdTZeRJGrrHjvzoXfuGPkmqOZB8EfAvqGj/LJqI3f3zxYGj/iERU7FTvz3NUHaqEQ
	DEWu8jGmr7swsOn3T7ILMqjLx7kW1mS9BS8iv1W++Y+M/UQRY/lissNDz3+KdBnMCcYECLxVCUh
	AVQMFpm0deMbI+M+Cw7bUVTwHe+M3falvE6JX+4WedmbeeDg1DeK1EOrI5/60yYUI99DGOs8pto
	WnKjptymvSywcASsAEg3oRkmt+7DIiT7nRXJtiWdKPkPVZMt5xM/z4f/TWbp2rt4Yjmj6SnGMkl
	p004MfqBGy3HaWynYipdRKIZ0XyrzBU2FKGaBq/vuxXCsDiPzMeG7l6HIbiKNFDnhJGsgsqA4Ss
	CEbDzjWMEDi+gtSMhlwbjEtZpzpUo2c6FojVRQTcIMlByF702B5EJ5mO4COR96inmtZpI+sP1tP
	BZ/OHh5GiwamBECK+cFhQsezTstY3jQRM1cYZxLbMip/lxi498kNsX+SRUGzCFDOF4FHSS5yG8F
	mQuzU5b7Rv9dgJaVioIzSxeUz97Mgic2HyOO5gJcteG5DcUgSUEO/pAQNYBndCQtUGhm/659y5q
	Xtt/bSvbe6B7SsZH0THkH2FTaoqogRrp155LnqCfstY+2G+l3u9mQfl9IqkgflZeU+3zETSHdTV
	X9PQrErNtKLgQq2Hcii54s/K5d+EH9rPRJJ8/7W2k+8+atDs=
X-Received: by 2002:a17:90b:42:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3b96f55c7c8mr795932a91.8.1797493979960;
        Wed, 16 Dec 2026 23:52:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:59 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 0/2] drm/tyr: retain AS resources on activation failure and handle timeouts
Date: Thu, 17 Dec 2026 15:52:30 +0800
Message-ID: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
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
X-Change-ID: 20261217-batch4-work-84233378d89f
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Keep address-space slot data alive when activation fails after hardware
may have observed the page-table address. Then remember timed-out AS
commands so repeated waits can fail promptly while the slot remains
active, and allow later commands once STATUS reports idle.

Patch 2 checks readiness before parameter-register writes and rechecks
STATUS at the polling deadline. The activation-failure and timeout
changes were previously posted independently in the linked submissions.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. The final exported patch emails pass
git am --whitespace=error on a clean base.

Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/

---
Shengqiang Zeng (2):
      drm/tyr: retain slot data when activation fails
      drm/tyr: stop polling AS slots after a command timeout

 drivers/gpu/drm/tyr/mmu/address_space.rs | 53 ++++++++++++++++++++++++++------
 drivers/gpu/drm/tyr/slot.rs              | 27 +++++++++++++---
 2 files changed, 65 insertions(+), 15 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-84233378d89f

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

