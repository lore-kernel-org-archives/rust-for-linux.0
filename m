Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120700;
	b=oiWvon4LDzr4hvnuIXuDldyqWuWXluEgDPMXLQkHAa7wHLQWUKgp+Qzd3wJi4yIVovAu
	 QNP0EMTLZZQn7ojiaLEOx6sfzN7bD51OU6obGX8s24N6eWzUN7pG0NuUE3e/05sAleLtL
	 PR+LZyMWtH4wFvTfkRgoMJimw3s+e4k315ZUvEcOBB5KbTlcW4xef/6YVObUZ30VmZlbb
	 W5r2c88GNSmyl8v3E1DkaOXdXhkhw7ZB/W6dxMiABdzhLALYm/PGznhvcAjxXzMAZOKi3
	 hWjiY2W6VxPpM7YWkTrGGskUUUB8+6/3H7h8yCs36a3FDOZXOamnRXIsqL9lJKemOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EnLCFMmBLGv1O7bBgrzCEx58mEFhc13SmxP5aIQGIYg=;
	b=icNehFuxmoiZEr9eCXg+pUd1SXn0DEqN/yO7WoZxFxXysIrUtdS/7WkMptXJuWBE+ihP
	 9/6vZ6mEO9qFauKqYr4ONfWEllNi9wrLHJioaZwDxGlyj7K4R0AtBQJjqDpNOZfoOd2oz
	 eHfqaideVYvYUBJvvBPBZ4jHkLY6izijTRSYB9Om1cK9CvZLzCdZ2MvmWGQE83dyfA9DT
	 k/KUmtDkgE/ZNtbNheV5cx3EL6ob+oZWkx/pE8QUlhbmlO8eLea3EPhKdC1fhHh3wEwZ8
	 V6Sr1qw9ORbHmRJdX0KWWbviFL9PLdq3zNnQjs33Q+QBN0o2y7mLZku5cPIj20q0Y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvpiILg6;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2237606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 10:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2237606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvpiILg6
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso84659815e9.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796120698; x=1796725498; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EnLCFMmBLGv1O7bBgrzCEx58mEFhc13SmxP5aIQGIYg=;
        b=WvpiILg6ff1Hrby7AWrCrlJCWNQ4SmAow+/oL0gEopDkuxmrBoFW0glqQluUBFHM+o
         +RaEytJp5kk7Qk5mezvBgPH7MrR6MhEQKvcqyG0el1VuALoMpC8wEZGYrfbRnJfok1wW
         KymqHnPzNVe1ymuGvezGPvwenZHq/uiZ4XP72FRIVF9qlsTQb79kYFTr3jqoy6Ir9Pom
         cYhJ5QugOezi81tLnNZKy6swC9+SEv+tF9snIfpgTNSm73p0TrWqj+OBzreMqiYkky8G
         8HDuxnMlVuThdzM3hwda4heRAXPH8c1tP87Jf6GRoscAJxS5nTQ/PVThTXdGBzFrwYQB
         afzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120698; x=1796725498;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EnLCFMmBLGv1O7bBgrzCEx58mEFhc13SmxP5aIQGIYg=;
        b=Wixjb8TR+UntKm7Z8tvtANfzqJo4AgZL0JgRRToObosdTaRweAQUODZCkLbAIEpwBh
         nCu2Am+yyaeukRb2pno0Sc7u28UheUsnFoAj6nnXpRlubqCzyZvSxn7/74wuSsPErO+A
         kEHtgm/lIBGVwkRl8OauyfrJ3hxxoPkqcWND5LOYFUV8qehLgcrol2cE2FirHb8iwWvM
         +HqSEYRaRgGCsng+1xbkfCIp0SND5M7f4nYnTCzbj0uT0v6mJwCzmyGbapWGFd5JOCvy
         kHuUn2LGhFvSZ2HK1mKOopXK6s3LDcmZFOQftuR5Y9Zt+dbPE3Vxq7o80dfR6rk+eGMt
         HWUA==
X-Forwarded-Encrypted: i=1; AL+hErGCgavtG09N7kwxjUwhppmGFWhaimim4enXWcoJ01e9UO5N1vAbeduZtWrhuFJDNmiBa/zazyMj37fvklM+ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4eo+ksDRbZMWkLnVdkzcLKN3i2sBhRptu/dPHO5VrobWt5ZvV
	rtGIHKYVGArmfRJOlT/aTX0vLlm4iRzLEAxHDvsuJYSX5eFBntba5INtB0a15vDSg6lwRFmaXhT
	gHbXOZUnLaVgfpobx+A==
X-Received: from wmcn22.prod.google.com ([2002:a05:600c:c0d6:b0:4a1:f1e1:c6d6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:18:b0:4bb:abe2:bbce with SMTP id 5b1f17b1804b1-4bbabe2bcc5mr271560705e9.29.1796120697677;
 Tue, 01 Dec 2026 02:24:57 -0800 (PST)
Date: Tue,  1 Dec 2026 10:24:56 +0000
In-Reply-To: <20261201.110643.1613182710699989646.tomo@flapping.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
 <20261130141543.3699023-1-aliceryhl@google.com> <20261201.110643.1613182710699989646.tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201102456.1906311-1-aliceryhl@google.com>
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>, 
	Miguel Ojeda <ojeda@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?UTF-8?q?Nicol=C3=A1s=20Antinori?=" <nico.antinori.7@gmail.com>, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 11:06:43AM +0900, FUJITA Tomonori wrote:
> I posted warn_on_once!():
>
> https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/
>
> With the current Rust Binder, a bug in user space could trigger
> WARN_ON_ONCE() here. If a process unmaps the tail of its Binder
> mapping, the shrinker looks up the vma with inner.vma_addr and calls
> zap_vma_range() with an address outside the vma. I reproduced this on
> QEMU.
>
> Shouldn't this be fixed first, so that only a kernel bug can trigger
> the warning?

Good catch, thanks for finding and reproducing that!

I just sent a fix for Rust Binder to check `user_page_addr < vma.end()`
before calling `zap_vma_range()` [1]. I think it's fine to land the fix
separately from your series, so your series should be good to go now.

[1] https://lore.kernel.org/r/20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com

Alice
