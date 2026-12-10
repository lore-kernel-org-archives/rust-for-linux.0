Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918335;
	b=eRn8p2I/BNHSXCubVHBCn7LiAnM3B3en+nbvF+mP3urks/A22+q+ncS5lqLx7kdsrykF
	 F7xl7FxLFprBmJSLgM7djAV6su59MZ9piS3p74mtLwHsIks+NebkyvM3p3P6J90nBSXZI
	 0nCZR7wWduw1unH8nJMP2Du36dGd7dyKwjcmt8doldqY/3fGUHCcdgI+5O+GSiIqfTUGl
	 sPivqypgRsNSCnCqClHFUcyCCga32V1Rz0gvWYjsq8AJckePdNjY8kqXmcUhUC5d/vVPF
	 U46qMMzo3rVxjVRbuHlfmt6ZiDqNltTgMTlDecPc9hHFCNbemQg4xJ3wGeKJn3S9yFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
	b=sZbT1utiX8J94CGCi0LJZECWWzEUBjwbk1aVsEP/49utWx7Pq2ImVXR0Lz9RgIE8RvYo
	 ITMnswdLVI1SQ379JmgvaXC50fVfiJzJMVnMcqW3NlJNrC0oLo4tm8XFvn9SAxl2NIM1M
	 ZfeFTaqDajOSFMN64nBjnz186KaXzNZ0qXY5yTYWOs5l2HHlAwmrQE3MRVEcAo4hoUNvE
	 xJazb7De7pbDnnimsZq1JjEgnmPUvr5lVk0WbnjvPvVOhc5vlw6uSR1uvYPC8hO/JXeoJ
	 KjbXpompmaOpkXjoeTf1x4D4/XV7TNTGb3IuYvExNLxdZL4UipEO8BGodGUQzsYA5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hloF+GDM;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF29606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 15:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hloF+GDM
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92134c4592dso8252886d6.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 07:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796918334; x=1797523134; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=hloF+GDMbrnUcMeA/BcIqndfdWyJeW/uhgyohSjR70jbguSsAiCAoRbBCslxA4SB/a
         8CizZrPvgX8/h0s3glEBYoTw4V3XvQ04mAjfxLX/jNRvkplf8Ccj7hFEi7rKnGix27WS
         wM7G8hcb35SHEMiWyRwYiXytrqbSFJgnBS6kMiROwpt1qrif4rDpz4M14omQUKORlvus
         2FGJj/4rUfcRWY4M+3KEdkYRFpVmteUePBflqk7SI9c7jG3Pfkn1vMjhkvgDjyok+dik
         FBbCcbcqA76dDAddkGmYD12WzUGtI0Uk6RVkIhX4OAfCImwL38QP0eCt0FqYmUVR2UyI
         sSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918334; x=1797523134;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=1kdwyozcbpBQiIgSuomOIu7liiZWoGas25NxHCH88w7lRAIQhdX7OoVEIcFFGtkimU
         dPib71xiA8gkK5fROge562mFoeyqpKFYOuTNhSVB3JaLRXGr15WEl4ovb2hg65wKxdFD
         fkCLxet94Hcb+g+RUbYmTmtqmbgY0CKUfadsSryeKBDf1qdTf9q9X2bPpjULdCy+ReiH
         YTNfjp7DPwLABt4QkeeWkeEep0X2DNUZAE3x2CiCu/SOLd0sFm7FNtbVRlscn0ew1C/i
         OugLNj72voBHxV4NcERz2+QwNNlFEoZag8Ph9u7AVEmwwoUFBQF+ek5w3CtidSyKrwVD
         HW7Q==
X-Forwarded-Encrypted: i=1; AL+hErFmeDSF0unwN09JX6CHlvPqWFHXs2pp9pK71Ra/JdIf8wHdp6TU5ymy+tb79jmGlrLB/phjxVMJGPapbON6Mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXCTLfBZTENHsLexDF3L4gSxkCemaRzfeJvmeF9oEzVT241JUu
	reCXkJGJCUjrRYZisU1RXjXj9pj9pMHluMAG65P4S1h3hDiXF51/0oSQUkOvugKXOWU=
X-Gm-Gg: AZFdTZdSSzkEKqFTKYB/Qr3tZn0hw6WblvhrGfPhijHYOj+2iwX7iufULq5xfCkJWN8
	HaKI/aIqRcVs+guyPFsDI5MOnFHbG/EF7gvBcz1TZ8Nda97wu8FKhJNfgCLuV6jyaPaSkV0AXb/
	A0CticYM5GLLEruhIUBxJr2Q7dU/VyIGFusbFTGrwNi4u6L4e7GZ752fFZwNfqWlOMeVcZ1uLrG
	bsOCruCitnEXhv5LxJWZv8RhrXzUOJ/4uuzUa7LSyn7zimJKDOktjWksCJzpZpFihzosMTLDlip
	Pp0gbDtznTZMkd7ati3hK25rEJpglM3JyCYcDZ3Vx3WOpIM1owYzp308/movDADkVptyEKb3w7B
	RYQjr4+Z9khBbFrCLHsIOSc6EQmZGQluxi/vQzVMXfS9Zfin7IqEuEtdJclDAIeW6f/SeS5ii61
	Z8zYwRrA3tQU/SRYWD73fO0zVY0F61xakIsY8BD/d9oUWg6rRXAtg21Tq+r5aNUmdBeHQ9PmB6/
	yE/+yTcgFjoCaX4zA8vsCZsxkzIlyja/Edr1PW2sZsQk9/Tk7BjDmWAlrxYqlNvYIlkmiersV5B
	ykiYiHhrEpOXWydysUD5HUpjBC306JIz7XGdwBZTDsuCVRjjag6OQZRwdwkCIMWXYZuRci6L6BC
	g7cKXENJYcw==
X-Received: by 2002:a05:6214:19c4:b0:921:f096:e47f with SMTP id 6a1803df08f44-923c3714301mr96461136d6.48.1796918333720;
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319ff58sm44264486d6.43.2026.12.10.07.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbgXk-0000000AGvR-2Ie7;
	Thu, 10 Dec 2026 11:58:52 -0400
Date: Thu, 10 Dec 2026 11:58:52 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Corinn Tiffany <corinn.tiffany@inria.fr>,
	"Liam R. Howlett" <liam@infradead.org>,
	Philipp Stanner <pstanner@redhat.com>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	Samsung GOST <gost.dev@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: Re: [GIT PULL] Rust XArray for v7.5
Message-ID: <20261210155852.GD1855835@ziepe.ca>
References: <20261112185748.8877-1-da.gomez@kernel.org>
 <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>

On Mon, Dec 07, 2026 at 05:59:01PM +0100, Miguel Ojeda wrote:
> On Mon, Dec 7, 2026 at 10:33 AM Daniel Gomez <da.gomez@kernel.org> wrote:
> >
> > Would you mind picking this up for the next merge window? It has been in
> > next for over a month with just minor conflicts with other trees.
> 
> Perhaps Matthew does (which I think would be ideal), since there is
> still more than a week until the merge window.
> 
> So I will wait and put it on top of everything else I will send if
> Matthew hasn't picked it up.

I looked at this and it just isn't xarray. It is a perfectly fine
textbook implemetnation of a fully locked radix tree, nothing wrong
wiht that. But it doesn't provide any of the special properties or
unique design that motiviated specifically what xarray is. Nor is it
clear it can even go in that direction since it has already made API
choices about how locking works that are perhaps inherently
incompatible with xarray?

I don't think rust should code entirely different implementations of
kernel datastructures and then call them the same name. It's confusing
and stands in the way if someone actually needs real xarray down the
road. eg because they need to interwork with the real actual C xarray
struct as part of a binding.

Jason
