Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884494;
	b=CU2xC47Ycy5BZspScHPs5V+rQ3G0k9nYW7sI/BeYFqGQBGmCiyRuMUC5GBBdL9okqg3K
	 U3iIFpDDVklnm4ihYN2TAM0yy87uPADslFN037t9IVoz4ZfpwxLqbYx0+MB39tXBonmf2
	 DYAQRQWlpZfv1cTpIsOM+tzsjrAb+DCfXQLAWtzFXLuIAEPCgrysm2KzUDa/C+xif9VWa
	 WQeK2aLFIcfv72TpGZqRLxjom1xkJq1nElv7csKH5kmdPIxjNRJUoogu75NT02Ja0Qv92
	 ZbbAkCRa6JF1uvv/zzplSDkSQ8MnzDWuorVm/iu+qoJxMxP5SKjdxSxsSgTsWKCXXUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8hCCzh1wEAlqJ0L5r5VSRyYtmBW8PcCgQj+65PgbX0Y=;
	b=ygtEV96Q4XxdomCsLW8HOEBj+igSgI6IJA4Q3wTBY1LnW7c9moJRPtVv+4YZpukN47Yh
	 h37aawNE8qsFwx8s1ZyPSvfTQZZPK04z6iC199IU31q4XHtsVAJxCOLbrHur/cLHriSXw
	 9m7xMaj93YJrxGrsx3KGsBFPXRMUk5T/fiRJnNtYZfGjL5b/Ukmujk0RetUCWimi8EYS0
	 Tob35FOPOnCQKng6Ld1UjPJhXScb81ml3THxnoVB/PCgVMWfGwEGfsHQtoGg6MJEUOT61
	 lslWFEK9xFLNP+vE7CidF7WhIk+RMvlJdZqchSXLn4y5y2yFjgCiQ2t8vXSogVgI8iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C82x1ohx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C72F606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 06:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C72F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C82x1ohx
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c335ff4666so85270e87.2
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 22:34:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796884492; cv=none;
        d=google.com; s=arc-20260327;
        b=SEDjiYNa4aW4zf48KftFLRqIbUg2E8zeV14BogSHjkRCXsYjmYhphND9szvLQmgZqf
         dRTxesIHBo5u6NxKcC9w1tjXgt48RggO3swAu7yoB3jaqp9JzohZPDqFViz12m8cQBoj
         62TC5Eis439KlIoSCBfYK07v7OmAxcOF02QVGo1R/VqliNt4/dpnZyy6hGr+4yuxnxEf
         hklvEbSYDxu0bC9ZXFzoF+lroREHygb8mf5vC3x7Wvp97FpnSEeZoBRlI3D0mHRPb0oQ
         JMIEz7WfLfDNnY+EwxmI0HkfKF+qO3S7hyCUvt9JyBFKGZCBozKY7zFJQCDc9PalIRFe
         K/fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8hCCzh1wEAlqJ0L5r5VSRyYtmBW8PcCgQj+65PgbX0Y=;
        fh=lKhox/Y1+MEzCOf1BerqOznYAWrw8FmZebrFoWpfiWc=;
        b=rUK7QA8O308++pFYWKGVQ4M4awb6tnhRjOT9wIX9Y2IzCZ3C9grykGgnHBGGmZVNMR
         4fU0HrotfivArNqY//4dlxmdBGvebUaBFmZLO1iABazK4ypygXZHJ9DzIamhrktzyYMv
         kkW6GjMO04fb7v45eanKJ3wz745ectf5xfOzRxvUwchplmiMk11/oKDJh3jefLicdrNR
         nQ8h9KDOqSv0HjymRcqAdyYk9oZJMtWDpg/Zp5zZY9So/kf8aQHBDv2QxcKlYK4prcyt
         4/YWqtA702abjd5SDCsx44zvWYonq2dcAkPineUB9O/c4OenZkNxg9GrYxsf8iXfDQlx
         fJGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796884492; x=1797489292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8hCCzh1wEAlqJ0L5r5VSRyYtmBW8PcCgQj+65PgbX0Y=;
        b=C82x1ohxU0BNU5Jr3biUjtyjmmN+vuKIcXSM/MhZ8GKWKzmm4fkKqWgZJWi9YZCyFY
         H9mItAJKDb0p/HMwMz4+3m6c3Z/eNYz6Qy+IMkrBju5xGyw4aVB4TZQaVNCtxGC8BAFn
         vhDUnAVQL11Soaa/ggYx2fASrE7rjwEn6W1v2BGpkCn5rni5ErXAfWOn/YnbAqXJDcfh
         +aCJftlwVy3iMpB8WtjsIqunM+j6zq5F8MvUj01IgMsnEEdFUY6PY3bxWCirJFJt1QfK
         zf4jS/kkzfkAxGuXOzbuiSv6+98zar8ysM/fcvSnD1WvE1ZqNmZwigCemXkN1VUQrE5B
         Nq8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884492; x=1797489292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8hCCzh1wEAlqJ0L5r5VSRyYtmBW8PcCgQj+65PgbX0Y=;
        b=XI/2PgxnV29qW3RTqKSKTrB9O+MLka3hOS/5QLEqSluvWTPUEdtYWefdzUE10qLFuO
         G1G9IdQ1Zs4GgOetke+fTsBxmupm5TctaLaLtg/+mNwfUMg4yWynkFnkURzCoBOgT3eg
         lTZsWh+VYfXJ5kUoRdbruAvfWtVdxFuJbAFFKuoA8s9xsJ26/DlniC+OniscKyNS2lrF
         YZdwaYtXusuux8+P/W7EK1UIXL388tVYQNPZtgRoTYEW7+3ysv8AEYa7UG+xR5oWMk2Z
         2y7o6l7zbNKJqZQ+981MAFE5CIKMVn7xpQEsCFGsAsxZEYs2qwDZ64fcFQuN5uv/q2v8
         p88A==
X-Forwarded-Encrypted: i=1; AL+hErGU6wiYBmjWA+zghsWutkyqLLWGZHPl4/XTPJb0feG06BMfi7GK9cMhlR49U9Mz/YT7+FfgVnXTLMak947wGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhDx/LvnObph3+nQErotFVKpRl9xfywZ63ckdATXPLvkRFzzK3
	Zv0WM2/S4NhFmOqsbtFQqC1LdPyd2mVjkvzBF4V4NNRScMTeZA8tQ57Uq/5Nze0bwPPZODEApgF
	EQLLUFr+UoJf1rIeCP7XfRcMyvJ9eYvU=
X-Gm-Gg: AZFdTZd4bBFMdEkjXMSX0InjSgXFSG8whR9JNSL19bB5y+RWWElODaiVvygP59hnE0z
	JRyMSV5UfFy/mqE3KlyrWjBBk61t3vZk+y5vjGfSHOClnZhHg7/K1dd92ab3C6M8eo1sF2RfbRV
	WDm5S5uLnCheQHOW5R/Xh4GirMVCiMrdl3M7l/gEgGmrFWIRssKXcSw6pRF9q+y32Nf3OiSC/0M
	97PfXbwhoe1+OpRPgUxBr2fFUc9dGFnVGAepM95Q4UEUvaZcYx3kPZ2yyrbORWV+bk6HxkaLFkh
	IiyG03iKeFhQJuiixlOwLsbZH9A59JQslTikOis8uO7LgwIBR8KHBXGm0l7NJAEmvtYXBB/qZMM
	9OWBK/RuxGHUmqKdAI033Kv2W3DY0GZz5vmvLqY66OW0I+YSrGxkKeauo9oMyv0toE5+2o568mE
	OYZPEro/00mk/pIx1x8b0ImR77Oug7k3QBEkFxdxFs2RYZsDGPzmy3PcyJLfy7LUeYp5cDSGnBG
	SqquQsyNNX3MocaT7MPWiazhro9ckTozUO9tmj/OuDRBMRErf7/PpIpVKxYaGl6NUbzbEskV4ry
	iojOmDQCUVSkvVdOY3c=
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr1052882e87.6.1796884491896; Wed, 09 Dec 2026
 22:34:51 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104231007.1240323-1-tomo@flapping.org> <20261209111957.15731-1-ojeda@kernel.org>
 <DNG9OMCFOBKC.1FQKCM18H2WTF@garyguo.net> <CANiq72=2VXwTC0SvkLP+fifBS5BgBU3TrVguLfw9EeMWqLJcSA@mail.gmail.com>
 <DNGDCNNDMZ3A.20SDCS5R4K52J@garyguo.net> <CANiq72nGq0k+SVfdCQ4eLMELxV=pA96nHY-GeV79Mzx0qQtU2g@mail.gmail.com>
In-Reply-To: <CANiq72nGq0k+SVfdCQ4eLMELxV=pA96nHY-GeV79Mzx0qQtU2g@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 07:34:40 +0100
X-Gm-Features: Aa3M54pexeq24Ew8huSyoBAkT2HV75IWA41SvJsjbR2a32SXHl4N3_dYlSgLk74
Message-ID: <CANiq72kNzejJtRxLSHhw8Q=t3bPsR44uRAA6_jEP82kA1-2hMQ@mail.gmail.com>
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in prohibited intrinsics
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, tomo@flapping.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	fujita.tomonori@gmail.com, jpoimboe@kernel.org, lossin@kernel.org, 
	rust-for-linux@vger.kernel.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:18=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> In that case, if we want to have hidden crates (however we achieve
> it), then let's have a separate patch that removes them (which also
> allows us to discuss how).

We discussed it yesterday a bit and agreed to have a separate patch,
so I will apply this.

Thanks!

Cheers,
Miguel
