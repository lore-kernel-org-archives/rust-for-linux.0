Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332590;
	b=189Jp1/cyMPv64M9+2F3ZhAO9vZHDXSciUYBASs7rJ1YHL+1ZxWPwFCwjOvJ3R2ahTB/
	 45my09yrqpJeFoGrzcgNFPTMRKk2APf3jod2lZ+QpQ7TIILBJy5hMMr3AEaWpK9WVDmUi
	 /hI6N9rc+B6w+wOQWxKYSwl0D66ZT6wdw2rQI0NaGdmOyVIcztGBxoo6TnCxgmzDGO1U8
	 OBh8dEhNJhv1eLZi8e1782xgo+e8vJOZasBBuCBQoTwMEaAs/hdZHo3bOxJBd1EHn9Gsf
	 WM19fpDUmnLRDFiW3DawdT28Edsqn94nCggUFVN4Xhdtotpvet8PAuEnDmK38HATAxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
	b=r99zrUJkhiTQAYiQbiYHufcm/VxmfGdwOzkAxovBAJyPXqyKsZBHGONKkPrMWxRW851w
	 AvaTxnY5BJBQyDNGoxKIt/DvhK9Za26Rue5EeU8t0rYawjq4LLa4tpv+im1l4c+sDug1S
	 lrPNK4zJZawU3zy8J5PD6yDSWYJJ3qQ1Uo5ofP8/Y8Py5yq5binmB27LMO2/qB4Q0ae7b
	 gla7cMpjpPuPEA8b0xus3VeZco2bqAMntBznwHMttd1Nmuk98vb9xY7SJVbutX4FMoE2e
	 UcJITy5NOvAmX4Y79v/rUUVETSE/+xS3107EQ4jpu6mxtAf1nr8u2yXeROSwGkG/o3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOKU0wIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF679606A324
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF679606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOKU0wIF
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so41177e87.3
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 03:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332588; cv=none;
        d=google.com; s=arc-20260327;
        b=JS0Mw0cg4v2EuuptsWDUt59IToOEP+WV6PE5pzYIkK4RgCo5ItzjYOoQ0Nf2s4b0Lr
         RPm9rbQFOjQcw0HBENKALjDcUPWegh9lq46U1CgMnHLZP/bp5ewlySkOW00W4a6mBpLc
         DBR8vUl2D7XU2ujRNFCOSy+rKjMhf80QikPycuMXMECEl6+cS/id6VkHCltvzd8r3s4N
         YLzirt6VHFnt7Pi5Yyv8AAeWZBQadOGcvQyh0jc1X+oQBcHCpl1yr6jfbmx5bhDDv0kg
         4q1Ey7Wtfb1wz0J2YAIDlUeAxZ/1B3cgxxePhFh+pHYva5BOIrGrBmNOb6hXTRl/AH/x
         kP1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        fh=nkV+NGMfWB3hbNlTxngOi7o7ungRhqhOs52dT4EUqe4=;
        b=C5I+op1PLvq7m/3IedgeBlJ0uSfuTHF/Rvg7TuTDf6Eftz/DvzkR1jzbU2lxkOrpeD
         SkBSlx4hD4qs/6GVU9LndrjhVecf4n5aoW5aVyzdvn2B6Ol8mXilUJRQQdnZBr49bg8M
         DVykMu5qQGKXuKYvHPla7lVqBPqEGIJe0z2wS3vIjUfK8m5m43gU14zBu7t5SNKRolCm
         NPhpoxdlqFfheY3ozZ9SdAvn1VnLk3cJCY+83E6/cw5swC+b7UxP0AHsWo3RMUiOi9aB
         7bJ8t4pQuXWSGJoi+Hg2w0SGtWFCs36oNshXoRVzfvulTpbALeURQt1epkKvTgvq8ajB
         hfqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332588; x=1797937388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=hOKU0wIFX1faNeaL9+yQJgPYnl00blM/cxm7W7qrRoXGkgXOBWpza+aYVbufaG/NZ0
         jJQ+aFVbgNCm/yw2VmHGOugzLA2nFqYLYhAsfDcYSD5Ie9G20Yti5Mb0JUb2UEWbTH5X
         nOFMoc49URzeXd9xm+vtxuZNYhkNlZK27Lj4QvqXAa77yUL7YlRKqRiuOx+BNPtHw3TE
         0G/Z+O3zo/kmGD2+5Ej8Tzt77OR+e3aL+q0fy/dvC+73hWaHQjTGWfQSFm1nab7SHYeI
         zYK50rwZdznWQ0yHLAa/QX6S/SIcAIW06qemJ4PSO8+kMXM++4leT/A3KlZclmr75xK0
         TMrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332588; x=1797937388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=cc5rRw5mnbPUfspfsFy4l5Zm75X0K5o6x7wdDn1nVRTM2ciOQXuERNCPDGK5xrg2sf
         AfU6wDLmqxiCNhK63isYMCMYhPmt8iN2O2UdFg+w1LshGL+ZKVs6Lnk33+nn0AIHzAiU
         YHe0ufXgu+Va8yEHoCQghXWwfz7BmEneQB/7zG5aZKYbGrj4h/g8QfV8X40c289NCQ6K
         4NDsmXXF0L6xVHoFcihrZnKOoco10MynkPwcBhx03zOk4xp2/BARMe1DpLKT+6GwDRrg
         8r15h6FVpBRFj4wFFycs4CI4aGtzRyDY2loP8FJS55zbJvJUZqV2dkO+rh0w5wta5SGO
         kldA==
X-Forwarded-Encrypted: i=1; AL+hErF55wLIduWVsfOXnCWV9s+1eAFIO7AwGrkrmMmD0GqFzBHjSOJJLNRYoXGA3DhWnZGV7OO/YPWQTVGgV0K6ng==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxwiFmWhddkcWvTg6QCTlMh/myr9AU8R1waHUcl/A7fGFek8S8
	ZZXiWcZ3vSO8bxsqc3Rp6XJy42I9YNN0tw7mL0kTXh8xUmPpm3szvZ69/x7I2gs1nZ5UQ9o0ysj
	mKQY5PupUBker/J05nL6O1/vySlMHOww=
X-Gm-Gg: AZFdTZeAVv/FPN91TCE4DMnLzivw1xZZTbP5drLS5x1pO28HsEc+04vMTqsbx+0B5h8
	8tpjTz5cDdkQuh6yLRNWxL/2B08+ADGoNyBTtE3RSkzHg620rVb/uommk4j8rlCNnSibMtXoomM
	c7xkahJMynFTOdXDhEh55rEa3CxvcIQHJTiEqaxnYqavpf3N1aUbyopY95vMosOq3u5iDn8fToN
	ww3Gl9PJNCRMfhQr2pJlgHwgy5U74RTVTk6li9uWBCA/+H0q1lq9mZIUn3xe4O0/jKOQMmmbWbz
	nYjcwVI+LXKQNKTOFow/Zz1BUeLKYPCfLFkrCNiBP86nqn+MOgo2BgtYrUVAJsodcHC6CTkOK+r
	/5zEquNjLdliXViPl//3ggGw9faMCIre4WcO1brcAiLF4VbjlDSi9tXAGQ5ZQqLPEs/v3a4YWUi
	jgu4u4lwdtw9r8bP6MAHREMT81EkN+GtOcymcb+4sGB6dh+ebdZdA1EpLwi4A2kIPv1XrWgSf54
	Uy83CU6C1MW9Um9Lb71efXcpFUydyJ6tUe2SysfGIbsVJdOsKDYE1nn4Fhi6GwK4GC3MJA+
X-Received: by 2002:a05:6512:33cf:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c53f0681c7mr741004e87.2.1797332587407; Tue, 15 Dec 2026
 03:03:07 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org>
In-Reply-To: <20261112185748.8877-1-da.gomez@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 12:02:54 +0100
X-Gm-Features: Aa3M54p91cuFJCKdRicSGXRWBPhGbXfTxItnC5SQpKqQBEHjSbjvitupSgvIOcw
Message-ID: <CANiq72=ZEva_UN6-1Yoi50i-g4=Db2Tfdwj3d3zWoTqHbH-v5w@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 7:58=E2=80=AFPM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Hi Matthew,
>
> As mentioned in [1], this replaces the earlier v7.4 PULL, which missed
> the merge window. This PR is rebased onto v7.4-rc2 (no changes), for the
> next merge window (v7.5). It has been in linux-next since next-20261102.
>
> Could you let me know by v7.4-rc5 whether you can pick it up?
>
> [1] https://lore.kernel.org/all/20261030101626.0-da.gomez@kernel.org/
>
> Thanks
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git tags/r=
xarray-v7.5
>
> for you to fetch changes up to 29f1617aa1dbd0803736403cd63c4965873fa621:
>
>   rust: rxarray: add rust xarray support (2026-11-12 10:14:36 +0100)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
