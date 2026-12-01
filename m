Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143721;
	b=eO7buASR37925Vb35rK8aOXdsSxRQ3vvZQJMgiBzztskyddXBNy/ipjh4FzXXgEapkdH
	 Heoii7eZpwTdjFDadPn8MAEPQmgY448yst9+ED4ZmN4L0n1l+g5i+b2wG+0jSMyweOjsb
	 Yq7FYAA3OwH3PJa4nE43zDu8stEAyOdmaaBGEzGn6Job6gK65QTJei2vndLcbH16YniHs
	 rFxUUGU80+RxweTEa70G8/EHYPc4y06daVbiT7Y/TPQXtXYcobIiJYvCAn6luyvv0J9+K
	 aIV4x5usIChwaOZ7QNpvbnqeojcKG6bsMUC7+TtTLU4E65i2e9Pwv0sTBeWUth9X8qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
	b=SaL+Bps8Xd8AAQBtreUnndtryaUjZ+81q48VwBJLWlzfj1aigghS3C2V1HamjuFJCuKt
	 PVIznwAi9QnpatKzxbfQACMIJsKl0UdN6zkbRBJZ4slrZSOmER3FmUTiyjVjef//nsQ13
	 iZjHmRJknzhL91wTxfX06yn6ibwsp/pF4XbKZSKuKs4yJWuNBMR2BsHdz15IMQLulqVXZ
	 hVfsxvQi66aj7TG4XIi8fNbqjXLi8t4d/ek+UWrwTjYipGOVwZt8j0fF2iXwe9yJogmLb
	 72+NuVCkVoSK0funVvM5jdvLmzim1VehdVcXRJCG66Tge6KMx/+FSOHuSf8Gh9hDt0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/AWw1FB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5290D606A322
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5290D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/AWw1FB
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so228936e87.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:48:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143720; cv=none;
        d=google.com; s=arc-20260327;
        b=k9Z/tTiScjW7E4vjeRA+VyywbIQ8Lru+5xgzr2ufh436A3KuAN5xCKTDAr9F9nHL3k
         H2OdT00y/4a9y7HL98a00qcjz3GoSlFqHN2Pyf68ELANhyKFYN58ixQYkMG78VrF4MsU
         9tfSTsFLAwSSHDlXNLqORVJBeKluly7nXRUXlkVvOLTyTRvO7gl4PW8IGlcc6/VCb+Bq
         1QBOI12HrJlymuqD4M48oy1mc97QjiymNRJTre76fSeCBoOlkrkbQ5GnOm0kCjpIMQgN
         o/yXfuexbb6VqaNEkHkv8iplTZ88wXbZb0JyvSItkcXjhuT4dgSOjg0rzJgE+mJWrvdi
         oySQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        fh=nocLIS/t71hmklBvOmrE5svHAgteVp6xqLRg1FWiccE=;
        b=R+qpNPD9+Jxz3eNsThJU9EX6pzJ+YtsJoC63lEz2UMLmZEpi/i/I0v76VDRcgtKNgW
         UBJhXFWoqmq3SLgmx+0xNuqk0XFfefg2MiRFksa1SD8VsmBh45C0TiSteGTWy/W/a5ye
         jtg8X8fzRLR9Inu5lYRR5Ql89CfsnFsW3VLucACuYjnhvVH5lhQylKSIxm3nrQWtsC6x
         fZaGja+GcRXOVDp0wS4qnBi952otIJK5/PFSicMWw6piYBHWYQTHaNnbI7CwuxYjA+zE
         KJ90gJAB534OTPWBiuGUTzVp9RA3kS8Ovbo7XfH6/E8jzBgOXeViZNhv0yvJFqHBbPYM
         JCCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143720; x=1796748520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        b=s/AWw1FBjqgFQ+0KKseu3n94RhB4+GLhiBe1viyTQjDxZIGgiHrIDeCx+eRZqw/MPF
         s8e+UO7qclzafcfBGSMo0JhErBF3mz5KntwdUYCb8jYP+zQzVi7JVDg4ZMH1v393SXwZ
         0HHf/+ZJ7n76/GBbLiF06RR/JnIP05+swqq+LK8WicL18abx7V4TCE9uz98TohPKNO58
         7keUamrbvfpPP/yAz4s3fLlopYxeqXYTtK/4+ONslNxo5YFlXUitqWdV68k31THkO8rH
         2taJv+ewIyySYwqWt9tk/UjfSc4ZwmaJamBa7INkLPKzMhRQh8VX1gGWjckYgKEl/82r
         AopQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143720; x=1796748520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAVSAi7UG+TP0OaawkfNrZ35SQr4J5kijprbRaEfZXM=;
        b=Jwf1vRqP/WtFMOUjNDJz0DZxQrSgJUfinqv9+DYGGbP1Syktbl1F5+32Kyv6kTZnjv
         uNTxcjc7RSLKJs17EFcwWvwSnr7TW11eV5w+bRo9ZqNwBv7CXDEZ3uwFz8sXzouaKL7W
         ZN0oHKFpaoAgHw69m6XQ1cD1jR1MeSgEz5chC0+4Z/tEftntMN4Pv4lvI99ZO1ylMhq0
         p2EZj0o+r0Z6ZFOiW5HcC6yQQm0yd4t9zIH1AFa3viA4arFxMEQ29LIwefmFCUgL6Y/q
         8wz0azDXnxws/VwMI6SW2FRJ1+Lzb6HWoRMoynqaHhMYpHdo3+vVtxIjBujCPfXgtM/y
         ZYTg==
X-Forwarded-Encrypted: i=1; AL+hErHnNFKi7Q2Ip66ksapkZYFj5RZ/f0dXoi/wyFZ8QU+2SF4OwBn3BvoMnhC82jzuA5fQxRqBDKhGDZasnVNJkw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2OrRFgC1PC0WAbhH/pCi+Oert/CUxP57ysTJedtUplJq3N7H2
	dwmB8FmMeM9ccYudXaTmo0VhuYFd/nCpgIL/ZGzzSu0TpgX7arpAWSS0jzSlTmQ/oLWGKvaFMjp
	WL9man582fErtwaV0Rq1kblmYz04pZjw=
X-Gm-Gg: AZFdTZdwoAI2V4j4ZGRm9v7KzuHDRUhmmVjqB8pVcRK6lJNbPJNNWyJ1p2S8C2E2Lg4
	K3eDlUzFWQrUVSa6vCkFxY6dmQKSbKf918pSiENkn9v4vNCC5oousv/ig/HlhzeQSUK9YjRiXHL
	nPHcGu0ObH6qu1cTABKerKeoaQ9BpNjMMVblkeks8O6XhSA4w9UHgzsbcZV9OK+m7LP8MFWW/LE
	r0bGFB6WNKIuRckUebA4Vjsus9LTOdeiJO1EdfihHXrUR4oevZqRedhNkTFdebWasM9kU3epvzd
	ZfhuYKwV1shpSORDGAFF9WvUF+lXZS00XJ+RBDDtiMCnWKWGDYnvRJaWDnRTr1NwjKCseqPTlED
	tqkS/U+4s706M23vI4BzlcZMjrwoJ2Z5LCIIfXKXrRaRdekPo8HpB0JDUI9CpV1yBmw7LNbvIvE
	P5+w8ck3cbnHno/itvzb754ePVM/hjzoraxAOGAGGsyHdy09zfTsSc87AtqJAOkalM0H6EusbH5
	QhiSYi15sz39uESmvYCf/jnzAv+XM4uo6exLyONjZzRZgyYC9TXPuZIcrQoby3TDLR0Czxd
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13478938e87.1.1796143719634; Tue, 01 Dec 2026
 08:48:39 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org>
In-Reply-To: <20261118224826.2491684-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:48:28 +0100
X-Gm-Features: Aa3M54ohX3bgTgCZ3-LLUD3PcjNNf1H54j1YtsyaN6ElAwcTxlv5yrwmnpupDAE
Message-ID: <CANiq72mxSiFycWHoBxvPPkn232TSanBxzC0KuozprUG2bmaBSA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] rust: add u64 division helpers and fix the
 pwm_th1520 32-bit build
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> This series fixes the 32-bit build of the TH1520 PWM driver with
> COMPILE_TEST.
>
> Patch 1 adds a math module to the kernel crate with Rust versions of
> div64_u64() and DIV64_U64_ROUND_UP(). Patch 2 uses them in the driver.

Applied both to `rust-next` -- thanks everyone!

Cheers,
Miguel
