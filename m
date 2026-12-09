Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799741;
	b=Dq5Y4A+U8HrfkG2fgSMbTevJOTtgocV5T/Nm3+XGHPfCQFi1/tvjI6xyVsqvWJ76gjPJ
	 1ynvhjEUYFcn4bf2lnxohvOT7sYYpD1kUFRJmyzBl6rnGyY/SvtyF4gE+cEorBVNBSUPG
	 fDcdDos8Q8Yx+EjGWyMmLYY4EK8ot6EcD4vtfw+GSFPg7882CbmmVmW4Zm07HvtwQ3mOW
	 UhzitSDTXRXrD/OyJ2xLlg2yFHdmHrcNhYF1UwQFtrMtSVq50FJkVYG4kAjQluxjpYYpL
	 E6WKUsk9pgBMXKOqGISpX4TqE+HxADOkFw1yjTPO0JtrLV9BD12kkmi0l+Dg+5zdvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ppkluE0ZjTKrb+wsQPB4PZMD7ckvMFzHoRxeLBb0doo=;
	b=DB2dkeU3mqNexToehOQ6skd+spLgo5Ym/kDQsE2JcaSdkdoe67+U8777mOHkaMTz2stF
	 hT6KnFlsVDSynDl7LVvZrCtSr66Gh+OTPkYuRbliJGZasDpTAuXXVmSvlt2RLA4S882Ig
	 9IpnQDCGCIpTV7nZZraz5tz+tkxVn5Tqzqzn0CaU/HRgTaE1ag6HMI+cjkJ+VRbzG1C5E
	 y2plp/31PsKhVbWyuF8WGekClx3tTm36cNHl6XGN6iMi8Y20jXBw9Es98W2dPMs0sYG2d
	 LZLebPlmN5GKlRp7mwvDYPQcmbkiLndU38Gm55AndVMV6vupVF5TMd8OO+haobEG19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hq9VI/eo";
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C65606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 07:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hq9VI/eo
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so2520955e9.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796799739; x=1797404539; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ppkluE0ZjTKrb+wsQPB4PZMD7ckvMFzHoRxeLBb0doo=;
        b=hq9VI/eo0h1A/XNWZBomMMGlIOe0PCZWQKzLYYtLh8jaVy0T169PdKnllJ92X4vT5Y
         5GzHUrnD5gE1mZKk3Gm5KP5uktpk2kUP4ePRfqIwd0zRDq9X2EYy2RlY0kANEicz1C1L
         C6B6WX3wcms4RshS9RMO1tibM65mDqbZV9mHEUXdH8w4W9sVZfr7Hjr5F5fgLO9V8Urm
         QFbPUvV4PfuU3dN7iDgu1+Zaqk0LCghYv+lwroRddWnaLtqZuIH4qmyyNscKW0ewyVnx
         dA9iSdGaQvJFXsTdrHPsqCTQQMHkxaaHzVQNWdoAhtTI81C5yZFX0VrlSwAVoa9aiNHE
         Kw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799739; x=1797404539;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ppkluE0ZjTKrb+wsQPB4PZMD7ckvMFzHoRxeLBb0doo=;
        b=XVI+Unpdq9gETeQZdsTDATm7uDOP0G0fjJ2YC/e6AA28v7Dkyxf+MF2wiCTPC5RSKW
         wokNdWwsEZ3AaVCpLapho7S1hxfmTZN7AZ8uH0aFXfLnCzOl2qkp9bOvq90rY/MI9Xqk
         LdJP7n1Lm4FFIVmlpdH7z4p4RmSkyRpxREG9Qe1/c+197L0jmBD/yf12RQbhRXT0IGr4
         +ebibs9XjACSkaHjDXGj2TI2r/rixdxncqR9eAW3yMEZHLVo4zWcgBf+k+cDJM8Fy2sc
         HOWyoZUrV+21N0fULLSaE4hhPAzFoO3IWW1bk0/6wJkwXuRZCDPxorBbd5XkM5YkrWAm
         LR+A==
X-Forwarded-Encrypted: i=1; AL+hErHmdfBOR1VaXlk3m6xAA3Q5yntaf30Z4g9tJNnV9ZgLT2PbofKYSYwfy/S9ILJgPQgTeV6Xf1j+av5S41X3XA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/PezlniHS2M8uXlGGb88pzNc0tWXK+4tI4Ru2Odoe0sJQT95ZZ
	d9Goazky4DF8EAHO94H8WUt8O4S9RPqIKo1s6f+MQKUSDgYS/Gg5D45kqw3HwoZcH1S2x8YnMV0
	5WBDH8/XkrQhd6WXV2w==
X-Received: from wmbiv9.prod.google.com ([2002:a05:600c:5489:b0:4a1:e925:1a39])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bc0ed0c5f6mr31393135e9.11.1796799739039;
 Tue, 08 Dec 2026 23:02:19 -0800 (PST)
Date: Wed,  9 Dec 2026 07:02:15 +0000
In-Reply-To: <20261209061459.361239-1-liujinlong176@163.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209061459.361239-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209070216.395567-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
From: Alice Ryhl <aliceryhl@google.com>
To: liujinlong176@163.com
Cc: Alice Ryhl <aliceryhl@google.com>, liam@infradead.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, liujinlong <liujinlong@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 02:14:58PM +0800, liujinlong176@163.com wrote:
> From: liujinlong <liujinlong@kylinos.cn>
>
> Add helpers on VmaRef to query the virtual address span and test
> address membership:
>
>   range()               - returns core::ops::Range<usize> covering
>                           [vm_start, vm_end), giving callers access
>                           to all standard Range methods (len(),
>                           contains(), iteration, etc.)
>   contains_range()      - sub-range membership, returns false
>                           on overflow
>   is_page_aligned()     - PAGE_SIZE alignment for one address
>   is_page_aligned_range() - PAGE_SIZE alignment for addr and size
>
> is_page_aligned() and is_page_aligned_range() are associated
> functions rather than methods, since they do not reference any VMA
> state.  They live here instead of a separate utility module to
> keep the page-alignment helpers close to the range-checking code
> that often uses them.
>
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

NACK. This is slop.

For details, see my agent's review below.








We generally don't add public helpers to the `kernel` crate without
in-tree callers. In this series, `range()`, `is_page_aligned()`, and
`is_page_aligned_range()` have no callers at all, and `contains_range()`
only has a single caller in patch 2 (`zap_vma_range()`), which is
already just a two-line check.

For `is_page_aligned()` and `is_page_aligned_range()` in particular,
even if a caller needs page-alignment helpers in the future, they don't
belong as associated functions on `VmaRef` since they don't operate on a
VMA. Page-alignment helpers belong in `kernel::page` (alongside
`PAGE_SIZE`, `PAGE_MASK`, and `page_align()`) or via
`kernel::ptr::Alignment`.

Note also that `VmaRef::size()` is already being added with a real
in-tree user in [1], and `zap_vma_range()` is being updated in [2].

A couple of smaller notes on the code itself in case any of these are
revisited later with actual callers:

> +    /// Return the virtual address range `[vm_start, vm_end)` of this
> +    /// VMA as a [`Range<usize>`], giving callers access to all the
> +    /// standard range methods (`len()`, `contains()`, iteration, etc.).
> +    #[inline]
> +    pub fn range(&self) -> core::ops::Range<usize> {
> +        self.start()..self.end()
> +    }

`rustdoc` warns on `[`Range<usize>`]` because `core::ops::Range` is not
in scope in `rust/kernel/mm/virt.rs`:

  warning: unresolved link to `Range`

> +    /// True if `[addr, addr + size)` lies in `[vm_start, vm_end)`;
> +    /// returns false on overflow.
> +    #[inline]
> +    pub fn contains_range(&self, addr: usize, size: usize) -> bool {
> +        let Some(end) = addr.checked_add(size) else {
> +            return false;
> +        };
> +        self.start() <= addr && end <= self.end()
> +    }

If this is ever added with real callers, it would also be worth
clarifying the `size == 0` edge case (for `addr == self.end()` and
`size == 0`, this returns `true`).

[1] https://lore.kernel.org/r/20261204041727.4021092-4-xinmengs@nvidia.com
[2] https://lore.kernel.org/r/20261130230914.739923-1-tomo@flapping.org

Alice
