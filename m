Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651354;
	b=BWY5SRAegKRWqSK5vG770c8VukCVy3QRIWcpFS4iHZMiXCMRwmk4l1XuOP/32DQSBG9s
	 cbW/XRhfxWLsv+KT7BFLMOjU/9qRy93qRBYoab5qD8KXk8OGnlUqQabbLbpZtGyCaG8I7
	 UgYroBtlRuOVV5Y+/sihOFTsnPg/Z7+sNiEH+oSydc9/PCSWhfF/uz2dhDSloButvUbvF
	 dx6vsCJx4hl+aPqxEkcOyoJyz/hLiCUyatspFx5YBD58AJn9NJhwP88F4owBr0rp2QiYW
	 lKmFLz+MVimPYbvxzKuLLQ6guBJ3jlcWlK3O2qJ3yBGgG0WezmykVQMwh51eZdnDefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
	b=HxuumOsUG1nuFFsBvDvAWYp/cpM4JksU4vxEjYiL7vJo0evM5lWdR4f89Vm2iSXuZoZZ
	 ZGRG/Ppu5ArYKr+RIyG0Zv/F4aGS8A9w+8uH77ycMb24t4T7aQirpDw7T+J2stkxVfsAT
	 qICMFs6Uxa0JOjOCFyr6j053iSb7KRT/jrrwCwlIIs7UogZQPHCcMpk55b6+LO6anhVpE
	 3Map2tI8gsAcNz2vq7nPeNjnanxiMWvkXZBC+H0tLronAzPXYt+MMQt/+dxeIymhoxr0p
	 Y+s4cUbnQ+p+jqncTvCZ/fQRoXGe3NPuvPFnLlyEY6tHwarSU6tmY8sk//VoRSU6ENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qd79sclx;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D3C606A680
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D3C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qd79sclx
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4d16be33341so2570899f8f.3
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 05:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796651351; x=1797256151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=Qd79sclxg/ojTAoME6u6hBMZFrVUef1JZaI7hn11uUVtrl80Rb33jfJeNuST6/NYkT
         I/zqyTPgszDb4pzTudyDPJAgclxyrC0j/5PwDx1DeAJj2whbmSDbZIsT0o8P9VlufzuO
         it109pj4W036tCTp77LecEb2M7ncXXkImTlC7IyoWO+z6TlV1N49KYGWjdc4YZ+7ITUg
         pBdMawujjmFaB9gimSNNzEhguWp0rdhPCf/bAP49PCM5gDg5PiMFCFg+aiyYb1kLnHZr
         TsWXC4S0Cwo9m8PkwGCSbj5qvTb0CHwB75H5UxT1a7awXTAuGgHc2ypK+loa8ejfyZCW
         vXcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651351; x=1797256151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=Hw2AldcGOln9r1Wed2Eihb9Yycs/n2IiFYICqQEQMsPsRcZ8tdzwwF/gyBcpSnRTbH
         pX4l0n2WtBsZbJhWU6egWQYggvN7PoR+EPCXTjrY79A2P8TfGpztUvgkfHfv3s7MuObS
         iUTxYWq7RjGCXK82u4N1DfyHRpN/8IzAGUDgch7Inj64IoczyxkIfYUkG3JG9odNSZPk
         i00hheVNMo24x2HDYc7ZCSfqv1fCMZa3Z0qB27yIVwmNlR3DCGSR86zt75QlHkWhq/+M
         y8s/c+F/3YxtL5Gb2c9puF5sRQHsCFTm+BxDS0rSZ2O8tohp1Dd4N2/2SGB7Dl2qzRVo
         2FCg==
X-Forwarded-Encrypted: i=1; AL+hErGLnvwvHADHK+Zdo2pLW3AcixYfmAfMfsnupiyvf6DZMAhZ4GbHGDg7DbvP0OwnG5vVFTq8bC3a60frBsW6ig==@vger.kernel.org
X-Gm-Message-State: AB4q+uHB/BIR7GezmSXldczvULQnypPIFE/WZx676xPvb8MJa8Iaa00a
	jSV+xjTbf5r8wpZU3zxyQS5ZXXMxjDsSeegvgOEW0vn08TBuCcVQbj9ix5ih3FAz9wp7kKUvQ88
	mxOS8RYNtXJPAauDkiA==
X-Received: from wrrm16.prod.google.com ([2002:adf:fa10:0:b0:4c5:4468:fd71])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4812:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4d4e5406c4fmr14406633f8f.19.1796651350007;
 Mon, 07 Dec 2026 05:49:10 -0800 (PST)
Date: Mon,  7 Dec 2026 13:49:08 +0000
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206193147.618146-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207134908.3591254-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, bhelgaas@google.com, kwilczynski@kernel.org, 
	alex@shazbot.org, xinmengs@nvidia.com, ojeda@kernel.org, boqun@kernel.org, 
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, 
	a.hindborg@kernel.org, tmgross@umich.edu, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 08:31:03PM +0100, Danilo Krummrich wrote:
> Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.
>
> Commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") introduced the support_driver_override flag for drivers to opt
> in to matching through driver_override.
>
> Upcoming VFIO drivers such as nova-vgpu will need this support to bind
> PCI devices through driver_override.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
