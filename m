Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143763;
	b=UGDTt7rA/U5JmZvUyKtVa0NdrCyJbO7QvSsJEq/HI+WEJe8aQBxx01vR0JbzaBctE4jx
	 UUaJHHj8KAGY5zDWZCJBIeTSuEmMUuQUh62sWiRoJczuMYyePQi0plUzWVGeYS5jeUO3G
	 kwBIP3PTTKEGGmGE083dEGWJbM/nwWJF7QNWjbwSDMjd78Num6CsOLDKrjG9r6vF31Df7
	 XEtO00PFN6Wsz4VYlCTe75RoZUPkYda3VNpxS0ms9FmD2uyQ+G2XzuWh2T42SsDsGbHKW
	 JU3ZVltP3cQJQGhEH/lMkhVdTDl2lLzz4KbwzoChqXBBFEzxHCsHwL5+w1q8m37wJ7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
	b=ei6LxYr/ihZl7jEura3bhDgrKIqZ2FGYCjZ+OTEjbHeCdmNGKrGNUJBwUudo2Av5qnUD
	 ySOM5LBFYB03iCJ7HQEtmZ73rnyY2qBdikhmQlu1TJVQrk0v7fReO9SzF683iCjXgPMfD
	 7LyGcQIFJ+DZvDHt6BGe66kQebMv7bYtsf74uhSQkuDfOM+HRfVEJ1K88vj8Cc79xatxe
	 vtsy/k8WJC5hC2xA2K/k92qos2yT8w0P8wpJ09MuJFq9cH94z3E4KSaT6uM09AL03SBd7
	 HQabEzMjVpbtejqzpgujqat+OJqlAOt8G1Q/swIuhZ7FUs7G9+g3lq0jwemItnyGcgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Av5lD934;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D744606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D744606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Av5lD934
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c335ff4666so476907e87.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143762; cv=none;
        d=google.com; s=arc-20260327;
        b=SgGl3xxlAGQc8mRI0P5aWpKphICoufnmniwAxfvvV4quU5BstQNl+XyvGexmnCVQOJ
         DRFWCXg9JJehaFbUVXOshebjyt46iS0KptWj7lkE00q0ZtGybLCoCm0wDtmmlGUJUczL
         HpuRgqz/rWRd4BcpKiYf7ancMPzVissp8xKvAEc+dW/zukjDdOJcIVKN93Pau5YOBwuI
         lzMVtjxXLfEeTyKcTabTCLJrIVjQ5DrdZEKN1If0cDmGufZXkHvPxhKIG6Hb0MatFrj4
         8Kr0OvZCnjzVYd6TZcOV38gUHt/clgpP/sg9Tnv9p9doGPRrTyILncg/k4lPMjJ2ujBh
         58Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
        fh=P/xyN1DGvLDbnGNduEYxmSSKweut1sonvfJqU//Ft8k=;
        b=AuUqvyXnh2kk43CsnUXVhxqmAvM4DB4PaigDwywSh+kDLEMbM4nt9bSNAr8ucHoHPN
         s4EIQWgfSyoU7Dka1oOxY4wQOegS+tokL1ad5hQuCnQC/TbxPXjoPbb6K+57bbZjSQxi
         s1Q3lMduW2gC9QBjNJAB4IByq9dwXj3wkzqvKP+s1GiKOl6YtuujO3feQ7T1UFXCgoU6
         ro/ivc28qLjJHl0E5oIHUdkZYw1b0+xIg+sKDGs+rs2osuI5GPVgg0nmQl9nK0R6Ev3O
         OwbdOfDGU+bkdjO2L2MWtBlwSW/CcbW1tEzP9S5VXt2fn8VBbluUSjA0da08xaZD/p9r
         DS9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143762; x=1796748562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
        b=Av5lD934Mx9aacvhXh6jy73A6N6WZdU1ZdgU8/2OCZLUeqzzttEVgUVLb7dpO1kY04
         KI4T8KWdOYOXrjNeyDKteXMghnmFct2b3lLhFxYO+AfuW1Q0DNbiRWDsHrVx//hqM+jc
         UuFwcRLg+wWhAZuicFDLIWyxmBMLWfO3yNfmWuUr2c+d0kaUIq8WlZxeQHILEBUArPGz
         VT9Gly8l0Poc49cvUt6+XAl6pugAtaEPTrhfaQww+rq/1yrvpwaiHOfR70FanjfkTkOL
         XHqX/FY29XkJ2y/4vAmdN6z/DEc0Px3npChr3G4vBoBNgRC1z/0R9xPx9tGNeJ6A2+Xs
         fY1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143762; x=1796748562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uq10L6J63EL02RHJ2AkOrICI37GVOTZ/UwFt+kEhMp0=;
        b=Grzb0RcHxh0DKKpGZLhWQPdv3PB1MCz6w63VNPvUhV5EqSmCdi5dQa9Ew6w7TiE5ic
         tnfCBy4EKDRqwev63LI3qfgIcpdo2p1mvOoy5q9zD/OksziRX22WgRk+T0WflBWRc0He
         L5UnojOTiAxuDhSpbyXZMy+1fmlrutMJH3QPEkDSsPHUNEf6FY05ad8S4bfzUy93XLZS
         uVvUW5vqnWQX3iDz3xC6UYGBl+bn5L1hCwKmRWC6e/5Z1QRk+GX6lbl0zm9LFaE+/uHL
         hzmQGSTh7j18KXDwCAveMPcVZ4VRQkLe0ydZGOCgAlWug4l69pnqX2jUirJ1xhwlAxzi
         CvkA==
X-Forwarded-Encrypted: i=1; AL+hErHmGBqo1/BoEBR4kT+PVBS9D7VnFstzQT55cps4IFhO2uXZjvmV3B2SSG5ougXE8obzOD9FWYtCp19rtcYjhA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XCHQv/o+GLcVp5m4uFan307yRLmpV/gGuLRBKiFCWyClkOg3W
	PVr+IZVAv/IlJs/SVa2NxnE+zWqaHRo3IdS8WnE/aN5KMU5/5Ojn356moF9o+M4Z9iEtVKK1eaa
	89KWNgVYMiy9hMAsaP8U2pRLPBZvkqBM=
X-Gm-Gg: AZFdTZc6aLo8WHnty5Ai40VVuS00UC+0uyaadAwtDF/2uQbCALXQLoYabFMfKxp5Ci/
	SvgTcppcXaMEwpPyXvGvXyElRmv6jVTAAyjYL2JdYB2ab9FTNXVaZimmK3eKERAAYfT88a9uNyj
	zU6ErQLYBzr/clHY8VCbw8ajLqgiZZBkUmXxv2CN+CHqET0vf5NIJMcw/JQWbJcyd/SThC6hDVY
	yYj3K4aRudz9S8TMAOVxdjI5LR4nNtbXBdvM44Ag9vXzWzbxwR9By1sib9AfMKXKyT60DxD1Nfx
	bgHsuswjKcquTEv8sloV6ZyEfF73SPunDgKPlEDdirvr5oZRIvtmeTxiznx/VlN+QkM2IMvsYn7
	ig3Adht9RpFb7FhBCGqEDjsxj6HI+LpP31zD36tmAEepLSRzt/8aenEg1b49NBLpFWSSiemp6Wh
	sLtPEIN8uL6mK6017qvI3kSzkkOW81rn8+M/RAkUYxHyTCX/A8ejsg5GwvrC8ByZb9IVYKujhG8
	Y5t6ZgukQExjNmxUeaa92nZ1gkspPmXOp9jlBMvcJ71y9QeEvbhwgaDicE5t1HtMY7ntOjf
X-Received: by 2002:a05:6512:6c3:b0:5c1:4a47:b86b with SMTP id
 2adb3069b0e04-5c1bc785b7amr13260940e87.3.1796143761805; Tue, 01 Dec 2026
 08:49:21 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124074138.450793-2-ardb+git@google.com>
In-Reply-To: <20261124074138.450793-2-ardb+git@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:49:10 +0100
X-Gm-Features: Aa3M54rzTIl-Cn_loklDg-wF3WhVp8biWN9FK5aLE1q7ab_F2Dgy16tTdlqSzHs
Message-ID: <CANiq72=q4FPpc8bu7961-m_3mSj6VEh2OHhw7Fgx2rNidsg0Gw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: rust: Pass $(modkern_cflags) when compiling
 inline-helper bitcode
To: Ard Biesheuvel <ardb+git@google.com>
Cc: linux-kbuild@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Gary Guo <gary@garyguo.net>, Boqun Feng <boqun.feng@gmail.com>, 
	Matthew Maurer <mmaurer@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Nathan Chancellor <nathan@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 8:41=E2=80=AFAM Ard Biesheuvel <ardb+git@google.com=
> wrote:
>
> From: Ard Biesheuvel <ardb@kernel.org>
>
> When CONFIG_RUST_INLINE_HELPERS=3Dy, rustc emits LLVM bitcode instead of
> an object file, llvm-link merges the C helpers bitcode, and Clang
> compiles the combined bitcode into the final object file.
>
> While rustc receives $(modkern_rustflags) via $(rust_flags) and the
> helper bitcode files are compiled with $(modkern_cflags) via $(c_flags),
> the Clang invocation that performs final code generation in both
> cmd_rustc_library and cmd_rustc_o_rs only passes $(KBUILD_CFLAGS) and
> omits $(modkern_cflags).
>
> As a result, target-specific built-in and module codegen flags in
> KBUILD_CFLAGS_KERNEL / CFLAGS_KERNEL and KBUILD_CFLAGS_MODULE /
> CFLAGS_MODULE (such as -ffunction-sections and -fdata-sections under
> CONFIG_LD_DEAD_CODE_DATA_ELIMINATION, or architecture-specific code
> model and relocation flags that override defaults in KBUILD_CFLAGS) are
> lost during final code generation.
>
> Pass $(modkern_cflags) alongside $(KBUILD_CFLAGS) when compiling the
> merged bitcode in both cmd_rustc_library and cmd_rustc_o_rs.
>
> Fixes: 3a2486cc1da5 ("kbuild: rust: provide an option to inline C helpers=
 into Rust")
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
