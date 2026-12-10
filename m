Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906409;
	b=JFb7lDDS5Gd7bXSKWOH8nnoDHkDOqxvuoqdsf7C1RGvUnrUlSaqR3Dqm5COD8jhWe5Ok
	 I8nRxPOa7CW5qfATj8lAK2+9ZUwKrJ3eETOhAVC0zAZVgfFJW+K5hvoi6nf7JtBdoZPRz
	 Kucz3AiFmcHY8F43sxXuxcfTtPDE9kRXtK4IgqqE/wXQaBMhUtzQkXI2u0PjHSUyCiZHf
	 X8om4Ar2YIrLL/BEOMAc7uoSDbvNCjghfjVEdhVJu0EmuoLDLaJZoalM6TjssiHlLKvXK
	 MHV/pD3wuiidNCkGvPprLT8YSBWEeShjgRj772CeAD5byBxubpvmBjKkDUrJRxtY8xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
	b=UHe9Gs3GntDBFXC7+XBE09iD5JVo+UpMseApLaM7ZZUeKoFdTm3G2p0qegjPQUv5qKFQ
	 qvWLj9KYx5BXGIO+DwnTdp3nwf29Z50dgvMCvm/UHVhkK9JDlG27ueh1oldsSgw0NZw30
	 KEQetASH/DVDayYQSvEzOzxQXjNBWm3U1cu63pGi0TLW7nUaulK9mKx02TasWcbjueRvf
	 GgcRz+K3cyBSxiSUSnSX7FsgKMBBFDTggDfUna0tFjOIcaQh9O+ENhFUtLUTFMthg9rlK
	 31N74X3P2LTnUk3cQLt3vYTOGtD2J0DF8hgjsP59XJ1NBHz9Zpz6C7KEAFa/18JuzHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a98cQBcN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF16A606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 12:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF16A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a98cQBcN
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8643070b8d8so290458a34.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 04:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796906408; cv=none;
        d=google.com; s=arc-20260327;
        b=FaVPYTydpvtcf2uKXXtmR9EhEy6yL40yMOYtnr56QP2RTg1xKzMSloO6VNmZqN6309
         ZOAvHie/mP0PmDhCLCv3809oKwhPPtwfdIhzpdW19zsF7Ao2JmHqo2JtV8VehUUTCf8P
         QZPD2dqEWasI3MuDJ3lvGg++2JT/guoc7ndyWrZ/35+VSNBTyi+r2pk+LraScFOalfBL
         5rbTL9dnmxejwNsYupZqvet8Fq1ElO1OiSl0un6bZ6O3+v++09yvl1bL61XJoQklp8Cw
         Xi1ZrXIMLdJU8Jm7VmO5om7PXbYYNDphH9ypEPrln6/ufFVgPx0Wwqt4vVNCARJ7vhiZ
         lt4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
        fh=lFviuwIe6Xbcqm+LRPMEopnCwK53YcsfZ3Rka3JkHKk=;
        b=KvYChu2DBM1BSJJng7ks/tXxu9+KIyVGCFkm5kUPVBhWSos2UjzObhM+37S8/YiB3X
         iVvVoxDRruLOGUo0d2L0bKTtvAIV6qASxvXnxQatKcIFWZrtoHM+s/ofS5CsSngcKTDh
         SdkE1qfQr/INZOV9HcG/CCEn3Mr5RUJhL7SwsN39jGMt8fkfz1FljLmWadgjNJIS4AGy
         F5dEV7wuUtt0pSPCc+R+oqfhzrzFfJEDKiMocmIuCtleXK3H/HhG3tHMjgVEnLkygAhz
         Eci7XF2TRVUxKgknsNQuL5Dqnyr8L1OnruZdb2xvIv/HeEjO33elVmK0r+hWOJmNN3oO
         tJ+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906408; x=1797511208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
        b=a98cQBcNhRAf8Scm3IlPbTNhR0pQD2AF2nYIoATIy4+Usm7Ele+GLrZmOKWQf5JfO7
         qg85DuZfbqhb8bynyiNEa30lP17RwgLKYw9Rt3t95Tvm6sQbXq4thDV4aaumIRqW660P
         iVZr/t3hvTdUaRniOUTOmpG8UxRMDIMU55zsVXthcYPwStcG8VOFgl5gHiajZQVGYyHc
         wrww4KtEUie/PzLu7lUc7WQUBSaxaA4DdBtlTfd4jFVqZ/0my24hl9Lj0jrPOPXycfBR
         H6HgB+fVhpCDnHozRtAuBtQIkKGUC6lCDZC8txh7+jL2QlbUNyiVVPtbLf3GLsQVPXlk
         COBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906408; x=1797511208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=728F3dDRsOSBcz71qckof950KE/LuBn3QlWYlfcWw3I=;
        b=x4zNSK6LtOjJB0O3+RFDJ5r6zkIZqM2QxHoXitDvvswNvl0luidF3WERwsEgYws1HW
         CKrm2zGY+igGXJF9YpUi/Bm5h24B991iqpDa095T5sqDUPlzDQ8eYbUvFx2n4vY6Gq+L
         rwBQFvy8jre1lKke4ieOHJp8xEwqaREHcgL4g4lTE+xY+wAFSKiYjOg4WUxNp/mmJ2Dm
         sIGOhis1Yfz1qmc4qTcugbb9Na+3Mvtfgi6/2PAeg1CQdrhn7olfio4PlIsOHG1xnIDH
         VqvOo7kxqo2AaT+s4atRmDIpPaPjwtgQgEt1qmn2LQPxtWphUyV9aOPHF+erkhIgBi5T
         dFRg==
X-Forwarded-Encrypted: i=1; AL+hErEe27YMkuL73Q1ggVGpC97MVx4ljOJJ5tPe55q0nMlkzLib5wUED2SXb/4qhXjmi29ELgbpnML0m2bkLbVAvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/A3/c72rtuv3J0DIu8AzOBCt0gg+sGT+KZJoJr3Wl0+HqnZyXN
	Wr0DSnFBC2L/F5kQJ0ig6Rq4G9MUrs8MvtT3fU39o8CLFX1K2aYBcU897i/riR6OBcxrq7eHE9f
	QyBP3I/rHdfpHStKaZRQCkxp7o+BVJlg=
X-Gm-Gg: AZFdTZdQ+mfcEyobvRdupRPtzqu6j1PJDpKcIQekG/OMMSPsgx2WjwbKOHEJ862x5in
	1o6xdY4aDikN6gftIkYZWW8FExdJkyald3qeIYWPgP1CJZ5PCp1ovKtxFHMsnRW0o1jJ00FSyB5
	bXum1JUs/fEIXAM8CWMFiLfKlEbKeM/ResZtq076g6Ea78j/w1KzQHU51Lj+QOyAlPc2TcmbwWl
	ZeRjosHXW7zCOnD8pMY7R0L0d9gwe38NH6hOJMM889BLZABXay5QWOTV6P/VyuEffeT4WRnUxBY
	9lshnfns8nyW4HBV2MDziI4R6iClPOMjJGROG1khK/ayq8U9d8H1fArEb1aVfg3VlNRweMQeyNF
	+DNmoMjHR1iYrWwFrWg6d4XuFFuwYYdsc1IdaKM0dEJjLO8o2j2UB9+oGVNhH9DtKWIRPXk7MIY
	m5OL0IAOlN45BKfwIwJDtvPDBSaxoEQvl5HCN3lGr30aVNs9iwgJnZWcIGRNO/iXoiblT7XFzaz
	KPOoezve2o3DuK/UFBBYORzVzEvtjmS3xH52rdZEmT+7jfEdYvbUH5SHnEAGGa4ypotSu9tcg==
X-Received: by 2002:a9d:77cc:0:b0:863:92f8:b6c6 with SMTP id
 46e09a7af769-8644450ad80mr4880891a34.3.1796906407892; Thu, 10 Dec 2026
 04:40:07 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210115726.68522-1-tomo@flapping.org>
In-Reply-To: <20261210115726.68522-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:39:53 +0100
X-Gm-Features: Aa3M54rxBiM6EfkaxuqdkfXcb_EeHjnvv_H4gMeXTXiCbsLn0ndR71E3VQ2oAs8
Message-ID: <CANiq72nTGVfcaHwb_tfQFD9BYC4GsZ8fzpaJKTo0G5eEdTpy7w@mail.gmail.com>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de, 
	bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	guptarud@gmail.com, linux-arm-kernel@lists.infradead.org, 
	linux@armlinux.org.uk, lossin@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> +        let cstr =3D CString::try_from_fmt(fmt!("{}", u64::MAX))?;
> +        assert_eq!(cstr.to_str()?, "18446744073709551615");

For something like this that uses asm, I would prefer to have a more
extensive test suite at least covering once each possible path within
the implementation. Could we add it?

Agreed with Gary on using the naked function support.

Thanks Tomo for working on this, appreciated!

Cheers,
Miguel
