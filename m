Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091946;
	b=VqzmygNmqE2sEDTPpfIsQPqrNJdfiNzafx6pIrGhDiqSqZhikwJndEPQnckVZ9Hu5RGJ
	 3yh6UeFebHa+P7H3J9hUkZeFYnZs7hoCLqZevCGHvly9uMNiB9tDRvm3mkocQMo2+JfSL
	 U5dr+5U9KuqYs6ztGSlArPkNkJgtj708yPYKXD3M4BlMVsHAiUTSQKoWtwpZ3tr/Y5+sb
	 JCvrv7g1KStbIaEuAviKzacpX+RESyOGT0Cos/TvbbwDCsXJu4/9pcfHa7QGjLDD/3amw
	 6OlnyCCFiqMG9j/kkDNSQv0jg5CY98F4HmUwsHclUBfbu8d4k+4tfkXaEJ2UHkbsmIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
	b=ZVWaeY8vesp/sdUir0S4Kng2kcuG+GJ0rslitjOZ6JLbm0wDB4Y0ACJ62XoWY9AouFiU
	 fQxfGW8cv0PxKmOsEADnWqi1MlRxSi1718go9GnCfdvpL1UCHvZB5Z1/61PB2k08ekWPK
	 7GJo5c3ypQ8cP9eJXD/w3OghfFpjfuVRze8rA7tc08bXh/c7tshJXSJkCvo49KBlGdSJl
	 r8B36WqtKzDZa5VgMeJmUSo8bdFD6TOVVFeVLa96FlbS5Hs8ek45E9j+tRbowwwbm1PtX
	 c9QLtvZgmnlIDU7hmiY5DnL+DTLwcNkELZcdaN9HQv1h5BTpYf4QFWEC21zOpEw8NBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxkQgeAZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F202606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 24 Dec 2026 05:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F202606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxkQgeAZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so20774475e9.3
        for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 21:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091944; x=1798696744; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
        b=AxkQgeAZGGweKqjJPoDZH9TndQoe+eF6blD6tOayYeUcCKj7TpK9uevFbx39KJ+rOo
         NIbPPj+QIeUwLRBH8la+KYVpxMRUQqNGx69vdJwhDweoftcYfbDXEhYCXyE1+pjdRowU
         ePVphv0FnkO77Skkwc8ZrUI0iS+TJQa7bYOiFt8E0yv0AsvlrOvKU3ecIuMMzYPWpEGL
         6pTKiYqdKtYbh+CMxC8sdV4AWYoPNOeCA+mpSa0y4GiQlFbcRYv7s8p3dX2rxcm6JlNl
         ioyNvD6XznrVj2GrfuJniOo2WgwUo+IUNq2shRvk4Vuyq8eh1Vjd3puFOWl+bSzXL4LU
         Rolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091944; x=1798696744;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
        b=cpdOpkhsdroAbprtraTxerwJyg2C/Hvt0C/j7t1I6Y8Du+IuJmElK9GdghAEve7jR+
         CVKtRaPZBfJAUuzyp+1Ls9E13rM4URiko7rhRT3ha5yLmRRBUqLgZmjOYS8oHQ4h+bTI
         loVXklb30y+CJ8IixhLVfng+vt3s++y6bZl1YDOVzje2b3bVgvvZ4aZzzw7Gg2nsTXJm
         u/fGPsPl1m6DUWLlYgR7N1528EoUtj7rzWN5Cf/Fce+HX5OFFwFJ3Rhv97y/R6ze1HrK
         ka2GlR5faLEwgfyx2hI3PI9YQ4IibE6fx79sYO3ZAcj93sXNIcVwExbIvVDsTWc8cli7
         cpjw==
X-Forwarded-Encrypted: i=1; AL+hErHb2MZHWgNh63SREC3YQsDu3cAM5Fgn+cU1qs2K4hxVHX9R0u6T5r7J2ksqtJ4Snq1bB1zSTA/rV9t1/LVCpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0EU/z+Ur/DD3O+YvafiMYLlz8FYkfVqiamng63dWiSDjLuEVJ
	0XAiu3IotRV0IuvfV0vF0eJpmDRGp9knEyd9tXaZz7qoxEcbSbtwXB6Q
X-Gm-Gg: AZFdTZcnCBnPBbM7LPLWJ4y1h/pKLQ4PXK5jJe9jYPceTfmJclpS5xDbvYNawMrOmkB
	KjNGWueMBjnYPIjViOUpHeHUDST0C9GOxsNmA/iv7Y7cd0rOUK5PvXQupj486Ih37XdjMcyOTQk
	WcZI2UgfKbN8Hzb4P4pSugso4/s1IMzj9hlT6Aa5VzGXqW6U0TQ0Qr2om3tat4tFbFaladxLc0w
	We2+X7/Fyxe1Cc9coqBd79Wrw4vLMfhxHTR8rXcvaFvG9XbW1KFPqEynLqhIbCeH+tq1evOlVN5
	qSqOiIErbI8rF8EP+RYm65r0nTOLMA2qoESSOWGeZmrw/makM32B1AOUwmDoDMpkiwat/6aGxYw
	QIK9vY+W3HsUWYY9CsGGLitRqX50+z2HYf4fLIvg+XendHnf4hi1xYe5ooMuBg6wu+gIff70ABy
	teictQpI+x3X4CsikcXnodRtna0/4ME3GV2kRs3ENQ2RaxO5hBKWINwIkUmu3go+jY8opml2a2v
	1a+unANJg79O74cg4Z993apwDTF3xjyinfzYlcYhzgb73XYcPHTjZ2vFEY6pT9ovaeMUE4TkSi1
	WUlJKXqKON/V8J3hSvY6q7PmPapa9dYvdewUH+h1p6wcj8P9RTFXgwXm0BaKoUhDlV0Koy5RQMK
	+Z5UA
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr123915375e9.25.1798091944282;
        Wed, 23 Dec 2026 21:59:04 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:03 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/2] rust: drm: Move DmaResvGuard to gem and use it in
 gpuvm
Date: Thu, 24 Dec 2026 06:58:54 +0100
Message-Id: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g1olJnSq5QuRpPaCNqSqAji3
 Z22y7f4fwcXU3G4FTuYrOr6njKqSwHdK029oHI2UEmhImqQbUQeE5r4iv2SjDFSZA7NNcQ6Qg4
 /Jk/dftP7429f2kG6+XuC4zgBCapMonYAAAA=
X-Change-ID: 20261224-drm-dma-resv-guard-727dd6486737
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (2):
      rust: drm: gem: Move DmaResvGuard to gem/mod.rs
      rust: drm: gpuvm: Use DmaResvGuard in GpuVmBoAlloc::obtain()

 rust/kernel/drm/gem/mod.rs     | 29 +++++++++++++++++++++++++++-
 rust/kernel/drm/gem/shmem.rs   | 43 ++++--------------------------------------
 rust/kernel/drm/gpuvm/mod.rs   |  7 ++++---
 rust/kernel/drm/gpuvm/vm_bo.rs |  9 +++------
 4 files changed, 39 insertions(+), 49 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261224-drm-dma-resv-guard-727dd6486737

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

