Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474018;
	b=yVkA2MfFTKd3eEVY0y1h0Xbfw4KCN06n43sDMx2Kto3e7MWfzFVilcY627sDCYKZ1dd+
	 p0vY9QU6syhv8MQVGGc5jBGtpv1lFIpRY8tMmx7/8LgBjx4M7SAKm8pjnk5v2Xqxz5IR3
	 9gNs2NSyiKubHcE/yN4l3ezv7P4IPlUdsgkfIwqNcI8dKZQAxHQt/xhj6Vkeb1T4xbyxx
	 vJLYIunYqjT9ye+9FoR4Bi9+NiWuTvkife0iVCVy+IUhMLG+P1uldCZL98ypx2TpXC5KV
	 WhbGsl+12YDAkM2YZ1KT6mJwk+1GKebH0PZD7LK9DXtJyKL6OaFUbYETROOtEs6xIVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
	b=2C5+/1GRon2P+rAGDFm/OZveJ7byTaq5RbvIkBmb/FR5It6EO2w77nKSCCtL6QDNUVZ/
	 hwIVmeyr+H09pmIMl8Ak1dV2kCDFdvw3YP+sNB7SaMdITWlIQL1c1vDPwAcygYkXKASJQ
	 WVI69rRl20wItQWyz2sdQ7Ad1VBpSi9z8VKDBc24KnLUTUcwnBBTqyduyqun9BxFtbrfY
	 kP9OqYcEJj9ubeP+Lu57kfsuSwrneyE8MKnNVWGZlAinE/dw+hSh4PlgfmD2rTyfYWPYU
	 K+y1cwAhE3gSiLU35Hk5WJZq706zI22Yk3jzuySxWoxnWmkuNjiOjbi656SepGlZ81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PaaMfxvf;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013C5606A322
	for <rust-for-linux@vger.kernel.org>; Sat,  5 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PaaMfxvf
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so11327955e9.1
        for <rust-for-linux@vger.kernel.org>; Sat, 05 Dec 2026 04:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796474016; x=1797078816; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
        b=PaaMfxvfdTbhtZ7i9+nzyhSo53qs9a1IV06eMQcgVGsUBLtd1EoMntzFeK9J2QsmPz
         hdC8YNyeTgQn0Beu0yZfXqNartF7yAltWGUCoEmkrW+DLpi3sTnYP7WJFnooBLwJdtGe
         LBZ7eKvp8YODL8nN0JLm66FpbxNyDJ3nhu2PIxqMrFKjQCcTiZNNHnZ1n+lPGk74dBN1
         /9OC77Zqi8R/gT8WHRtyJSFMPpTUGi4Zk6QGqtzAOcNscXlZxK5TySPfdXTQkUpQw/e8
         KmkIvrDEqbIIDLByypBiJ6qbE6NEK0JFQ0rAtorwrzwe+RwGgrUGPObdxv9Uc9lcjMri
         EulQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474016; x=1797078816;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
        b=2eZplrCX1H7Is8gNSBpng9JWThvG6bpqpvSArR2lW3DprzZ58THCwoOxFdlZMVUtFr
         I6wg8t24N1HeK0JWg8tVdMLoTF2Kmykuv8b3DWHWA2nHBAFZae46qGispOCS2LHZTCi/
         N8mhLJLDfPK7BpjJ5Y+YgcojABMC/EpeTQjDnGLl9w9tDWYR1UX3jEA7dXMQ5mmRx9nW
         09cpN9Ig0DO9QZoWFpmxf86QQeHjOm1WXwLCfzXoKgECUJXhUN9tqCRv9o5ZL1glzkqp
         zDh7o2l8WYi0b2gjeAmeDz01McMwBiVaQyylFXa3IDmZjqJuJmfM9nC/lmknZF8NvjRj
         zWtw==
X-Forwarded-Encrypted: i=1; AL+hErF8XFwYfxCIPpp7z1xI73W+I/2o+OGPxy41MqlLMdHhz8bm0SRtpWso/LqkbMfifDX23RhoHnv+AlLIGl85/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+AcPyG1kUR0o52fk9F+3351CcaO99Sq6mD6fqXqK/Kqsh3+cYk
	cMJW0NTOqQz8KddAxxoR31flip160ug+mCKdK2M02taKI81R5hHeyEYjNjDASxJF7JCZYGz1gCm
	77/Aj9r8AljHX+jQZhA==
X-Received: from wmbf9.prod.google.com ([2002:a05:600c:5949:b0:4bb:609a:3944])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id 5b1f17b1804b1-4bbeb8bb2ebmr101343315e9.14.1796474015899;
 Sat, 05 Dec 2026 04:33:35 -0800 (PST)
Date: Sat,  5 Dec 2026 12:33:34 +0000
In-Reply-To: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205123335.312569-1-aliceryhl@google.com>
Subject: Re: [PATCH 0/4] drm/tyr: fix partial 2MB block unmaps on GPUVM remap
From: Alice Ryhl <aliceryhl@google.com>
To: Sami Tolvanen <samitolvanen@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Matthew Brost <matthew.brost@intel.com>, 
	"=?UTF-8?q?Thomas=20Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 17 Nov 2026 19:32:17 +0000, Alice Ryhl wrote:
> Tyr configures its ARM64 LPAE page tables with 4KB and 2MB block sizes,
> but arm-lpae rejects unmapping part of a 2MB block. As a result, a
> partial unmap or overlapping remap that splits a 2MB block in
> GpuVmData::sm_step_remap() fails in __arm_lpae_unmap().
>
> This series ports the remap fix and supporting accessors from tyr-dev
> onto drm-rust-next, along with a defensive bounds check in pt_unmap():
>
> 1. Add the GpuVa::data_ref() accessor.
> 2. Add the IoPageTable::iova_to_phys() accessor.
> 3. Expand sub-block unmaps in sm_step_remap() to 2MB boundaries when
>    the swept head/tail fragment is physically contiguous, widen the AS
>    lock over the expanded range, rebuild the surviving fragments, and
>    take the preallocated GPUVAs before mutating page tables.
> 4. Check the remaining-length subtraction in pt_unmap() against
>    underflow.
>
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>

Applied to drm-rust-next. Thanks!

I folded in Danilo's suggestion to rename GpuVa::data_ref() to GpuVa::data() on apply.

Alice
