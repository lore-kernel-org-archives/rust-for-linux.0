Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795978234;
	b=fq7ir0xS8RZceGlnEUiLmoje2PVDeE5swLEisnRcdPRTYiqFUQSNHUYfxlDTXqIMPgTk
	 +n1d9HUO3nZWBGKff1BTQJfj8Ff30REm/qppu/DtMl2Ng/L0R9ZAkvVqfd85+DVGZwXhT
	 cwI5mc51AQTURVSA21wAV+ZUmgQU9w6oWIO9ojrWhdG8wYLvWc+no1SXJ0SYaPaRRE7VX
	 kA8sTk/lmOKlLML54JFQV0rp3FpHohtahLgHFRXxrF5wD+eVByL5GDd5NINK66D6H47cl
	 nTuxsXHJ71EKawxjxEoq+uJC7eew1M+5+YDoaoEhnvR4bpQibXeOZIUsLq8i89cq9Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
	b=DzBEtQPXTpo7U5ga4Nijkc5OR6V/OGv9GiMBpPKZcWTm/31NsqiP1b2kOD8SPUah9WHa
	 5wlvjRVm9K0AXhRj/auLCZl9rKBkbHdCZ03bZSm064WfLs10YXS2EOawoJ9M8cVUBfAfw
	 zSKJi0zV9MA4gz2sqq1mwqOsn17x61BJCflXoC/3XDVy+xV1fvqr3d2seAaSxH46tMwiQ
	 gFfL//YG4OK69YbZFsa284y/cSfajb/if/Ew1PJsxdkod+tOWXWq0eD88RS+RhsmIC4fS
	 SHN/cr0a4cx0KaLjeIYD+eSKw/pfmX2GVQsdFGZgBpn+jI6MINO6zKiP90hNwolH1AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHJmcMhY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E73606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 18:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E73606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHJmcMhY
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d07494b0so101488087b3.0
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 10:50:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795978233; cv=none;
        d=google.com; s=arc-20260327;
        b=oBCqd7li6Fw2EtXXCasAHG0uCUYROAVzFhgJ3nlpPklE2tRyz0aobVMMRWqRxnROx0
         9IogUnWOnaNgmYi6Nr9hLwy6SyXL4XMqLlRpprGgGKek7wh/cLG2wrceoCZYnSKIqiNs
         QRV7+DKp7ulNTnMevEeVAZLcdIkWBr9JhtQonM41FHi7SkEb/Y10OhHMqb95xpQBZ5Pv
         5czF4VW4q6SwrqUH9oR2Gian2+AUaVvCfAzAjKccPjGMZQxwhW6wB9gnNTEC4gpWrVWE
         g6GQeTQ4oQI2P39V40fC5I6nUE6py3SFlh15WHJwWE9bvDeLIsuiXq1J+/MXTF5M7Pfi
         ecgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
        fh=pDcJSLjVI+Q+PLviksUoGeilDGE4J6E6iwaTlZ+qwe4=;
        b=JCTFPywhFXXOXwflCcllDldD6HemS8yzfKnc0ZFBP+SQ9pmsuxBLslr6n2OaH5+gcP
         gIMxL4Q7Wo6phztukGZ+/WJCKsTq35WgmrR5rvehRqFgYpd0U27OymW9Xpig1U4GiX4+
         fN8y50DBDArmpEOtJfEn576EUymm71RJtVYoLBXum5O7Z3v5dWnBSndjj6V1IXUC+Hc0
         N7xpr6A+ZtKH1BSuXUAB+WsQQdhIlfUkgGF8QH4SULBPQcahJf45s29U6ExYe1ETtwUc
         M5i0OI4Ag1DTVzN+Hyd1dq19vCt6MBSFLCj1x5xZSHu/rO6VOx+X2MThebVrbLwx1WG3
         aDCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795978233; x=1796583033; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
        b=HHJmcMhYyPtJwIL2Xaf9yY7MVAkfksyGcqYw0diDJh66jk8zXtoTbhgTNbtPYs9blq
         DS7yr5EH9bxKFSrtZvtPe71OKJJedJbPr71tj1qQ5qZcXe14ArOz5L7ABumNa70fXp29
         eIYLbzkkNPcJRDZBIAawlHVON9xTWSOo3lrqEikt8JwbIV7Z/UlhXot9ceiwwOzLHAZU
         ois8/B2e9G24ojT5qh1AzhyWN9fh6hXDPHz6r9Fx/3Q/SdFplcK2c/M6wc/tH8PWHyIa
         eemcrMTdLVkv0TmI44LIkF0MVUgsr1ETvO9DfVqonRZBBIMPLsTQ86IxQBsi7k5aGMeK
         69aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795978233; x=1796583033;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oxy/rS8MaWasq3uqLXcj97RS7Tg0jslUubTZT2O9i6c=;
        b=PTDET4X3cHcA6hVWpOROxU5fWHzJMo1fP/WcPe6FOb3O6k9B1PvAzzyij4w9vGOVvA
         7eM9dCF8e6hRRgt8AveyBnaXphkFsKfKX3efYXoXQtfIWk8aiwRzUIJY7ymaHQBYlGyD
         MF52AZUt+cmVWmN+gDjl74Nqw4QX7koA31kvKUzO4+hGoiUF7Pil7R0b6y001T0NJzFW
         iUM4RdsyPKKPn4XwxDNMKn53ufokjn3va+686Mi4K4fIQ2OkXEDbhBKWwAyqON+HwxME
         qfcZmeX0t/VYbvQiR6rFfuAIL4yLM8dV4JSfnf5fyXm4D/+d39ky8KUHHxCFP5xNFHm3
         Phtg==
X-Forwarded-Encrypted: i=1; AL+hErHfZx0JbqXxgKK7aPKOoiyGYjS2shOCHL8mSlQrX3yUr2g92nRuH0KGCYmoPXN2Ul/I4KAHX//QDG1uEWRraQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+P1JOpLYrycZOqkJ/VzEHIWlSiLcIbcdOXXMySZYtlc90ZtQCr
	uw7f+G217/mzm9zRNjD+3irJG5ogzkRffJoyRMkRBz1db2WhwXkcyjBvceGXAKF0kE5viu1ilCX
	huFzOaVrDJTrB9MUFiXn83GwBT54oAuA=
X-Gm-Gg: AZFdTZeTlvztyv3flV3wmJmeKuZtqbnLWxkZwgPEexQQOF10dC7WZjrUpOWuzVuPbRt
	RZ9EWdaBPSYwa/NIJn6P8XMrWL5UjbgZ+9rplkTYNinN7Ehq2aDxgxj8H4vheJyzPKcScCcLqQX
	XpCXA6sT+wWp7wR5c9NyF/NPLkkSJetaTO1ICTsZgz/zDWQnYSZgMwyRe56J/gkiqavqzNEV0B5
	RKhKVvCodxGPiTW+P43AozRK+0gKhivGy4mEMeshM8MuBim+4DL/oy1BrI8PHdjFD/nvRI1RnhY
	75NiSgp5pIZjmlirl7WKaKTnyzyq09Jnx3BUQaMHX9Yh8tTJIYL/A46tQS7K0EkoMbV36ONw9k6
	XgSZFQhCm5rWv3R/aoXBhSqI2lG8HuTZEIw7twDvssgfBKouwS+4jOmDACAisXTndQUuovizXiy
	nzJkILjAJmcABhWDhF1pvt+q2IP99f45AD4KtdooQY7gCoPy0rJpskySdsd4CyZZV7cNjoMq84/
	ahuky4=
X-Received: by 2002:a05:690c:290:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b5201eff64mr124689927b3.0.1795978233069; Sun, 29 Nov 2026
 10:50:33 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 10:50:32 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 12:50:17 -0600
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sun, 29 Nov 2026 10:49:40 -0800
In-Reply-To: <20261129132136.1489927-1-aliceryhl@google.com>
References: <20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com> <20261129132136.1489927-1-aliceryhl@google.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Sun, 29 Nov 2026 10:50:32 -0800
X-Gm-Features: Aa3M54pZlARsgMsLDjOSig8ebM2IvnFy5yrEDMNsAJQccBEawzmscLs82MIRk-I
Message-ID: <CAKHwh-GRv-UmSETgfgByx0xrahsA4b1TnNq6K+U5Ndtzbcdayw@mail.gmail.com>
Subject: Re: [PATCH] rust_binder: Reuse the free-index node in the range allocator
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alice,

Thanks for reviewing the patch and for the cursor suggestion!

> Please run `rustfmt` on drivers/android/binder/range_alloc/tree.rs.

I've run rustfmt on the file for v2.

> ... use `self.free_tree.cursor_lower_bound_mut()`
> and `cursor.remove_current().1.into_reservation()` ...

I used that approach in v2. I keep the cursor while I look up the
descriptor, then use it to remove the selected node and save its
reservation for release. That drops the second lookup and the
unreachable EINVAL path. In my local comparison, the cursor was
generally faster with several free ranges and roughly even with one.

Thanks,
Peder
