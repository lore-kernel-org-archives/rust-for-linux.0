Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036852;
	b=XW85l1CyQyFb5by3vEihxEvs+Ft8tA93VBZUSbcbbTWB+go6dcbnFqN1JtZVUnu6pdJc
	 ormGuOcWD7ESVbvzGR4KEkZgvdSRmoAUGYbu3ocGZe7KxvXIWaUNy/MolsajaJp0jGJr3
	 w1iEtxVwAZ9Ag2y7bQ4PGJwx4wRwaUInPHtL6t2kXycg0Y9WfJyX8SoeMW/etADM3kKuK
	 ThK/wICisRPdiKLr5CKEwxyOGxo+b6lqPSuQtk5naB4tKnbKKm3dutIn5KqXzlqlTInnZ
	 l0EbXX16l8x1g3CcMLUblS7Rtb2vsUwovb4dgnLQA2OZgqDRjLhfkERkIqbHzgGxm+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hn2oBzoa6hweM/B1RRLvaFDxqDHaionK4om2KQ7hPcs=;
	b=4lq4RGFulViK/sXYFvJ8f08B82w1Y8TPPJ2OXB+QAvEzJOJl55ebOoxBXGaHdu2f8kOH
	 84XzlNb4uUNlErKE6b0yrfQZZhrS3arnNSUkwVIgohFEjzf9xiLTaxDdqW96p5h71hWMS
	 zb2Ms25uXTLuMaMmIcab70ymMQoPPugriV20wocuJTaV0C45VZwhxeb3lV16JPD7Lo6XX
	 8rlgREebQEhEsoVVWR0TUqhWyCTALlZjORDxJ6ToyPRG05sRsxnkCx0+l1N/IhlEjfKBx
	 TbhvkSLVXl2jV9lLUqx99jhZPuAQ7U/Pff0hL+TSgr9UCc8QwzFiylcGByB1Emr0SKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WHh/65oL";
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B59606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 11:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B59606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHh/65oL
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c4163a5400eso920232166b.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 03:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796036851; x=1796641651; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hn2oBzoa6hweM/B1RRLvaFDxqDHaionK4om2KQ7hPcs=;
        b=WHh/65oL9w1J7ahKOCqLsooVCteEc4Aa3qvFcY2z6tqTmvYm4jWxAaWZ9xwO73auVH
         2ojc7dYUHbm0Vm19AXNgyMbDcQ3RLEcKZy4I4V8D0HDqgip95ktVtSvLDwm1ly9HKrza
         ZmB+k8NQW6iIjdNr4gmA/UkaTyBN0FA9aTBtshn8i1pOglsaZZiGPvgWPNOPqv+PtXxU
         2uONgkvAF3+DttLtgK7iaH28AHZ8XwBNv96aoElQ4QNwUtSkrmaqonh4DxjSgYtTImry
         ZGp6zm/cqCE4kowa6xOUI5sqSmLUNXELQ5PWAFqYeCqws4rn+JOoc+jEmlSutxx3oXi/
         npow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036851; x=1796641651;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hn2oBzoa6hweM/B1RRLvaFDxqDHaionK4om2KQ7hPcs=;
        b=GOPw/HOvhOYSpwhqRplNiPoiq96PtR5Cc0sLlY7YCwo3LM/pjcdZ3YvhxafXV/ugl0
         LXg8tUY+0ybbee3Dx9Nzhs/DkhUFjJbF6Yai25TGUgdGMoIvDcg12WJmKFvLwp4s9fEg
         nRXf4hBwMx1+4RCWbJ0lUdFlhcto+1Z3o6Cd/nRSIkozO/9Mg5L9bX/djWjG85mUI3o8
         vT02vs/f9qmv1j5oauBi+Hq9JDARAyaZSYofpji9SQfzNGID5wiAOl744KDshtUkOt+a
         /LTTr1ibnhdz9S7Y+1BQ9cV12xqhRLRKDXFENKZ0co1hWg0EjXhPUBo7ox7ATNqg+5Lf
         1gYg==
X-Forwarded-Encrypted: i=1; AL+hErG5PT2UG9FqnMH6ZqQcsWPJUuXSy6m1KhUofgCQo4WtYVvjBywcQbLgTRYNqfmYHzeUjh1+n/l7FeqzwGJ1qg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8CYJiu6PIIVKBE/gAg1myRUNe9y4Ntp8KQAWOG7TuCRlRbGik/
	OlM49PZfNuPliO91CZlz9n23s3ij1WNPTyy8UzIaekabwBsPSmbo9T+1JxefkIzT2ZM7Lv3/fqI
	IuYjczk9Ds8t2P7QgWg==
X-Received: from wrva18.prod.google.com ([2002:a5d:5712:0:b0:4b8:5e5b:92ea])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c0a:b0:c51:5589:31dd with SMTP id a640c23a62f3a-c5155898474mr2484523666b.22.1796036850459;
 Mon, 30 Nov 2026 03:07:30 -0800 (PST)
Date: Mon, 30 Nov 2026 11:07:29 +0000
In-Reply-To: <20261123171042.62348-2-ardb@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123171042.62348-2-ardb@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130110729.3387838-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
From: Alice Ryhl <aliceryhl@google.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, rust-for-linux@vger.kernel.org, 
	linux-efi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 23, 2026 at 06:10:43PM +0100, Ard Biesheuvel wrote:
> bindgen is used to create Rust FFI definitions from Linux kernel
> headers, so that Rust code can call into C code.
>
> bindgen is a generic tool that is typically used on C library headers in
> user space, where hidden ELF symbols are never part of the public
> library API, and therefore ignored.
>
> The situation in the kernel is different: hidden visibility is used when
> using PIC codegen, to force the compiler to omit GOT slots for
> references to symbols with global linkage (and to allow the "i" inline
> asm constraint to be used with global objects).
>
> So withhold the #pragma when __BINDGEN__ is defined, so that bindgen
> does not disregard the kernel's hidden symbols.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Tested-by: Alice Ryhl <aliceryhl@google.com>
