Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734843;
	b=kJ39M0uhmaI14igR5epTIgYUBkXvkqdnGJd7qDOA5ALBianQXmRe1k9wur9tcJFxBafQ
	 P5uqEogT+9HQFrz63jPJYn/PWRQ17aGbZPb0JumKAUlT9lWLBfnvx1HrLc1vEscmXlHFC
	 F2En1JWzJs8YC3SKnwOH1EBxtE3RgdpsDnbRfk/ZTrj+ADwedZpJs57eeN8HxmBtUQJxW
	 VPva8W37xPVfDkvxNmiJzV4LIhs8Nbq6tBfeTdaV4Gp4klNd6o6dXhIprjgujpFwwFVre
	 zKKRvx6GHSxo3M+5wMVCuDa8BrBefEmV6gVyD6Vf+ZfOtBxnb1AUNwyQ0O4t7l0h8dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
	b=EbFQehwlFZeSpte/+2+facN8z9gYziFz2XL6u0Z6hV81fbn08dzxLEUJZzt3v3CxBJ0u
	 1hBMV2bXlOACokjj/F79gXDSycPFdcUblsZ1n09yoJ+qVK9SMJZMM7c0f9RU1QsEA+zXX
	 6lyvMsZ8Xxv5Uw88EWG4Zht131Kh/vujaHa6b9jaevSdNkA8raEV6/XQw/9J55y8Myazg
	 jal5R8p28ZDJMUhKDq+Fx00iOCx5JuXm84cZrXiEkbIVOx4I52TO4ZLFnurY2rHK/xJhp
	 lbsffjAjX3JeGVQ7YqNsk0fLKwaDdJvCVlMeCtzNmSLsO4ZeuwVNT06OB7AbJ4fq5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="cE/xhckD";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E3C606A32F
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 13:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cE/xhckD
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso39838975e9.3
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796734840; x=1797339640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=cE/xhckD2X4dgM9GuMPa7AdRyzA4nSK3CL3fU7pKK1p6nSLuEn7LtyiQ7zu4K/sdqA
         RscH231FNBCtN1ngXdo75sgacaFpAZzc4CTx1crpyLCMj/+0DPo6xpnBn7quLQjLXQ8Y
         1K2oNhegA1KVW2x/7xVZ3mnsq5jjjn5qTNNN/NHo2er9X+eeguQv29W7rTTNQ7wlda+p
         8+B6iuXzfS0UaYRERVrTU8phMXN2Vs75SBmJmJz4RPNJ97PiccUA4BaQ5lkz7PLYczNF
         sn9WSNpnt9X+yTFQViHrKgp1w0xR5HbJ7Zpcd+wmRsvRlVGmbg1hQxGZjdKGUyASG63T
         rXgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734840; x=1797339640;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=NBLwlH1PhYBW7WNonoH+7c7vyI1MiP93K9rl6hZPds0KOjLZlHcjHeTEvMP07a3OCN
         2ijVvrE0BRdjjFIrmOTubmVfYZ6pjrwp8rk3FnrzY/Jxf+T59fNo98oU090kXUN1wBSt
         pDfBR6ZjNlqmGAzh0cQnwhUGRxS1F4PFOrma/cn2Zsda5c6L5VL7W1p9w5T0kbPYIiAa
         MvNbkFfRtK4VJ0xgL1EYytyUX1Aopp0dAgtiUtoh+sQzNtV8MtjWNvyEMqqXtKuIfkkK
         dfs30v39VuMUq4jo6GCkk7jOwyjDFIBtHdxmLyCr0xs+3K9xVNvpcN0RDqKmF6rpVE/y
         PJOA==
X-Forwarded-Encrypted: i=1; AL+hErEC7gXB2Opvimjl2JVx/fi6zdFkwku26A9XdiYzKnUaUnAhS5T3GyzjALZUso2fp+JxTZjukBc6lAhL72SLIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HgQCEHxjYNdLrsPduB/HGnuYaRRi8h3OmnyhHT/Axz6HjNABV
	/78kAnFVl90wc66IzCBbReFE5MKzoVW2QnWHVN0D/MCcKUi/weBW+OaLGz2H1mdeBqI=
X-Gm-Gg: AZFdTZfIN+GUesk+el8yauWSADW+AR/jH5iawuTAlWHdLNerieQvariJZCsEEvVVwTw
	EtEj5H+6rNPrNRCduQwClPIIwPUsrbo3G+mSK42hLTCr2VkkKMzqC5DmZSUZ8vtr2DeN5SXJLs5
	QOJMTwGlQy4Dh6xY33DHB7qC7IjCQK9MJ7FkPh/QW8QKGAGuh/9Kx2QvnOpswIi/6Kw7w8SR4T9
	bmMkhY2/Xh2IpfNcjsrgF88jVGuoCfXLUwWrAOvpbi7MF+M01DIAcm+W9smm7kGWvZZm1oC8Qbb
	iF/43VolWDbZNiDOSJYitgPNysqu1ZKWYgVZTa6narHu6utyWHXKr86d9o0T/4XcDxq3VFUWUhS
	byLEHfx+MdicfvNMKh3lTjOE+Uso6cO08ZcUbY1gwvOsKHIArQpP9VqtKP131+eOBG7qYp0fDXK
	pkJp35GYhgQRX3o9AXu+ayn7OzMRb1in+NIwqkxUD9NwJtMmlqxNL6c9jqwoItpTUs3NLyxjwif
	J1nxbocqy2T1eqOwWi4KvglPLClAviNfXk1PtSfqyAOtH6Ny6NyEZzVQ28V/SNhHnKX3RZdc39B
	g+p0JrYGYiXvTbiqPE7RSILgbLwXOhoBMVe6BSlD7zFpzaPYPwwhKMaCcA9UpnrE/QcI3yiQl7a
	PYd/KKSrBzw==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr269314235e9.9.1796734838904;
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71330875e9.13.2026.12.08.05.00.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Message-ID: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
Date: Tue, 8 Dec 2026 14:00:37 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc..b23b2bd727a8 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
>  }
>  };
>  
> +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> +/* A source section's class is the set of sectioncheck[] entries matching it. */
> +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> +
>  static const struct sectioncheck *section_mismatch(
>  		const char *fromsec, const char *tosec)
>  {
> [...]
> @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
>  			 name);
>  }
>  
> +/* Which sectioncheck[] entries apply to a source section decides the result. */
> +static unsigned int section_check_mask(const char *fromsec)
> +{
> +	unsigned int mask = 0;
> +	int i;
> +
> +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> +		if (match(fromsec, sectioncheck[i].fromsec))
> +			mask |= 1U << i;
> +	}
> +
> +	return mask;
> +}
> +
> +static void init_mismatch_caches(struct elf_info *elf)
> +{
> +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> +				       sizeof(*elf->mismatch_caches));

Doesn't mismatch_caches end up rather sparse? The entries in
sectioncheck have disjoint fromsec selectors, so most of the entries in
mismatch_caches never get used.

section_mismatch() currently iterates over all entries in sectioncheck
until it finds the first problem, but it could also be changed to stop
at the first fromsec match.

> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..98c06e78db38 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -160,6 +160,17 @@ struct elf_info {
>  	Elf32_Word   *symtab_shndx_stop;
>  
>  	struct symsearch *symsearch;
> +
> +	/*
> +	 * Section mismatch caches, one per class of source section (the
> +	 * sectioncheck[] entries matching it), indexed by destination section:
> +	 *   0 - uncached.
> +	 *  -1 - no mismatch.
> +	 *  >0 - mismatch index + 1.
> +	 * mismatch_cache is the one for the section being checked.
> +	 */
> +	int *mismatch_caches;
> +	int *mismatch_cache;

mismatch_cache(s) could be declared as 'char *' to reduce their memory
usage. Potentially, this could be reduced to 2 bits per tosec by taking
advantage of the fact that the mismatch index is already encoded in the
row selected from mismatch_caches.

-- 
Thanks,
Petr
