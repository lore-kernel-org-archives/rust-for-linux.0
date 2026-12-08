Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726734;
	b=YZTGfjk6cjTHqNBVg++RntpgYZI4qMPRBzuukLZlO3YxWi3SxyQOSx7guWrSzfbgVUJq
	 k6NSJomg5Dz5nGzmGrt9iHjyuiMNeyuX4EC8Ol139KbGgUt48zCfsWhHgaBJoqaoXmuO6
	 bY2ym+yHB2wvmugF4kiI+X1g1Uotz/1lcFm7qjHZmpaaZ/IuzXiX6U3ss0mQP5iFMSUDb
	 NYLMmzkZJyQcS5KP3yjs8ikbfrF2kZuHhRvm4TTwMhKyZgosHUbuTvF8YwYD1zJqgGOwE
	 Vd2LqlIuPMo14gR72I14M0OqhIg/wS/CUQGIFeL/NYZ9yUMMjNUAxYxdz2w/YvAhwPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pszEWnLePUryCa9Su7fjMFLsi3EE51yXk8Zy8C6s92Y=;
	b=k6NZX+PFeVBcvNIcXcrYudwYbyV09dDUVefHhGuLMBeTtLqbmE0J/6L5fFrRaiteMCr+
	 AlySWmqCxMJQvuArk8/I8+y330VsvQ+43QsMZ5iqfdzR9BdOu1ID8OmrtoZNetrWaUGM+
	 0hgzGhbKAF1+QeDLXMUq8uOD8e+/AwKqHReLN2yFaOyNPaGADgPrEUneZ1QBQPUxxXUEM
	 fWuCwhIgWIuUp9NAXkSUBkLiPn79qSROHFnMP1fx8GnLmQs2Jz6tQ1ZdHamrC4ts3Katy
	 2Qt4fFJ70e/CGOm8dZZtR2HFEBO4x6l3I6W9FdCKfq1EVmrallIHq4avI6cqk0vVXEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zllgq12x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079C1606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 10:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zllgq12x
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94961b68685so389944685a.3
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 02:45:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726733; cv=none;
        d=google.com; s=arc-20260327;
        b=S9OI5pLI3zfvbE1itAQVGK6eG/bInOB24uXIoySVDmiJb5roI5rmKQ5+iyNM/dWw4a
         lsuE8D98zxmDuBUHtDu3oAVAZdRruwjAfOOU24LaDjgChzaDWZ/9jfL+Ez3Eg0wNZzih
         v6bzLKpIfx45SAd8TvWwn/xAvsZqIKr9thjHLT6RdFisLiKHBdQZ56bArG+A9QivFqsb
         pYDU75OFUgGhcUYlA0H1MrbDe7kQGOzWRys2LHr2dXQ5R9ZgucYWn4K+VD3kFv4cK+2z
         RhGgjeIZIgC4APs2nzbxvouJRYNA274zZZ7LaGBvSOz36zImhjc13w8hvPvxNxDPB9l+
         DbKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pszEWnLePUryCa9Su7fjMFLsi3EE51yXk8Zy8C6s92Y=;
        fh=hFGa9d/NydBzoZT3QJOHByQINqoNfYAq8FZr5WMTiTE=;
        b=lNCpL2v7Ko1gmUQtEpe0c6FUcvgefe8tswEqMQzBwuRfzzRyfpmoprNmmdU7DwoCxo
         7EhSolTE/bXLhGMI2fCOxxKrkGBUWEOyjnRwLW4nn5nD925fmzwjYEceF/QXVUXC5E8G
         OHT3SzPdQYXo/YR2kfRp41It44tlR0naYX21h36GpqUr05k4znHQABk17QgHKCSG0xqS
         /erHoMdZkzXqGTZ93BQvjw8M/ayqjs7s/WhzOydKIEcReBdZ99i4CCRK2sv1+FPhTvff
         LIy8GxwB5w1C2zEiO7YDnpIE46D+IyVTWZKVKk1J6OlDV5ujPjqd/woF4VZUSVRmPSYd
         yctQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726733; x=1797331533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pszEWnLePUryCa9Su7fjMFLsi3EE51yXk8Zy8C6s92Y=;
        b=zllgq12xM0bbiSyQ1UeTIMqCok4vOzLBeL1lpoPNcE8tB1tr5I60CRO9wNZQ/21LE7
         N4iLj/BLGVbMESWWJ+CmlRiWpMi/uRgqECHorbmBflzqXcnsUzw0C8g/sEzt2lMW8TsE
         qPjKfizmCK+T8gu8Ie6bwJper8I3yZD7USfgrCam1VbaxfaLLabcEwHA29n7ugekysOU
         W5w4e3l8UogdYcncxfZHNQFgmiSOtEV7KTe7zPFUpLzIesN3wgZcC/Tp2iSUt8aYUKe3
         fhTkvFsXL/u973cuAsfQ3/i5f0tfM1VyvydU8p620LrlkoPlOlFWcdm1ohsS2MqEAgv2
         7m/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726733; x=1797331533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pszEWnLePUryCa9Su7fjMFLsi3EE51yXk8Zy8C6s92Y=;
        b=ZbH0M/NSHi95rY8jdB0fxAVBz68moCbkUitJB0weHPeDqO1dH6nnx2Xmb5pymI4ogx
         zX0/r6eiaweaDktVT8DtadxvaZ4CHvDNmeMfCgFq94zDn6bZGAvlqI3CTCFyciM1pOo6
         Q5ohBHO5EHY8x32ticXcXKf61NiRzQMRsS9nl8YF0P7HIqVpMZBBkcSSakctEzVH2Unz
         5SLn1MBL5tsPzexkUfdgabctT3TNRmlQ5166cMDOmx9iLypRpOieRpgh1klrid2h4Iem
         XeGILO9/3/kYSFWUYjcNsr5FxyQa1jpGHX2L+V+GbmmoX2jFK8hCfyXhOfe2rYW0xuY8
         3mag==
X-Forwarded-Encrypted: i=1; AL+hErFIvli10w28k7iK2m1Za2ntGWk4yAPYQCQTiXutCDayOz7yKUNjz+Tari2cJ1qMufPqdGOgCE8HOqPihjsAGA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CC5PQkxmOwY0DEHa5O0dTnkHJyMg55KUr+8wxvjsr4Wz3KXPZ
	Uwq6twU4yvwc4y9e1QlAv2x7txRnY4GMoKxrXhPEfVeaN6xz6JFMN/bfWANevT/GRZcwFuwx8vj
	RBYLZ335oSewQpD6vrH+isv1DiD+5oN0=
X-Gm-Gg: AZFdTZfyFOcuGxCQkqlJZxLtqqVKUmbzjWq3aQTwyupHood85DXVMH/NpjqJwnzTT5c
	S52NiAGGRaAz1+t1et61sd/uXWUtVZJO9ADhD8SYvpJK+YcN+QEsMag+a/D2hdXb+oig/UTNjwX
	LfgSRriEquQyxXAM984d73u86xvauG7EUqLrJvzAgdH85TXIPI1dGt9ntoxGPRblCikTcT11fkz
	IT1wfzn5syL92lEdHw9rol+FfWzvOgbczh1XFNMyWthHIC0aomRMzkhyFKyyXHCntkK2iq8pRb7
	sxYDFMLGTZ469tSa1neytBDlkEN2VQrakbVlCL99Gf9sE04Lls/Xk81rcyKMIUA6t4NTNNOQCol
	vPTNH20WwPR0BK3ZbSM8RksoTYwayye2q5fj4
X-Received: by 2002:a05:620a:3190:b0:93f:22f4:f0cb with SMTP id
 af79cd13be357-94a82de83bamr2137715985a.43.1796726732964; Tue, 08 Dec 2026
 02:45:32 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231941.2321126-1-tomo@flapping.org>
In-Reply-To: <20261204231941.2321126-1-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 8 Dec 2026 12:45:22 +0200
X-Gm-Features: Aa3M54p1Aa9CnzOtNw2wJEsm5TbsDQV6fF0JYKQG7smPOWVinvt3pBvf7XVWcjw
Message-ID: <CA+YDrKC+myWroW0bvHgrJ=VGVxmrYEaoQxojpJCcWJRhOgXwNA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita,

I've tested v3 on x86_64: both test_warn_on and test_warn_on_once
KUnit tests pass, and the patched kernel boots cleanly in QEMU.

Tested-by: Ivan Tverdokhleb mbkchelofficialdev@gmail.com

Best regards,
Ivan

=D1=81=D0=B1, 5 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 01:19, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>
> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
> and a KUnit test.
>
> Ran the KUnit test on x86_64, UML, ARM and LoongArch.
>
> [1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google.c=
om
>
> v3:
> - Use braces for the do_once_lite! call (Gary)
> - Do not list the architectures that use the bug table in the commit
>   message of patch 1 (Alice)
> - Add a comment in test_warn_on_once() about why the once behavior is
>   not tested (Alice)
> v2: https://lore.kernel.org/all/20261202010150.1202355-1-tomo@flapping.or=
g/
> - Select the once path at macro expansion time instead of a runtime branc=
h
>   (Gary)
> - Explain why a WARN_ON_ONCE() C helper does not work (Gary)
> v1: https://lore.kernel.org/all/20261130230914.739923-1-tomo@flapping.org=
/
>
> FUJITA Tomonori (2):
>   rust: bug: make warn_flags! take a once flag
>   rust: bug: add warn_on_once!
>
>  rust/kernel/bug.rs | 99 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 79 insertions(+), 20 deletions(-)
>
>
> base-commit: 891145d7e8a02f22dd7715a331d800e9daece17d
> --
> 2.43.0
>
