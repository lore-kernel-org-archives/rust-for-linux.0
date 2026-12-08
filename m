Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727078;
	b=fkNKx7gEz4wUFlEtjOF/x54qsFYxEkm0qwqn8F4ZV9OO8PVAN5LAlKY9/M6r/Uai9s/p
	 2Jl9AOqdQ5mpjoF6NmQkRK4Z3sLKKGPgooyR6llESEODKJKVtQhueWkppaZ68S65y6N4J
	 uPQxt6yJV1NVTXC6D6Cn6orTWdEIaf5Op/RbLXVkifRWie7AIs1l8Zah0N7Ez0qYANXys
	 wIcrPeJqG6eJ3oxu5m9vjdkpvvfPcvAofc6m8/f/cDMf2ZCZaivCobFqFSSoTdCQ6/NFV
	 FyQPa97TTH0KlqK43f6b5AiMzhdaYbiOHxmqW+usg/ZgNQIkAxeTD9g+x8q7GCwDgHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
	b=SQDTSNv3GIae6zmLhCbGRpOLJ641k2tO0zyIgptuC3jRYl/fS6U+p/+BhUTFbXeXHWvw
	 gG4BPROsrtxDPZph4zSE+VBI5AFwAZEgXchR68RK5yY0+JDasaXD7FvQjDoDUDGnfcoGv
	 Nrqz25o6ZA45Yh4DU3Ma/+AM1792rVfhzrfjkWwN3JSDIXaFHItw0gSdcoRTXzuRSN6pq
	 COidbDRZFVDknsQTMtmpf96QivZVuCoUn/JXMxRv5Sq7HEs1zv8DhjO/cezlRJlFPv6Nw
	 cexGMNIzoDxic4ZTPeBW7TsQwX5Y706wHJuiiBQimQZgkG6Y1PTNR1Yj5u9+g2zXNTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVb9ZLhl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D976606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 10:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D976606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVb9ZLhl
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03d37ab97so113921fa.1
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 02:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727076; cv=none;
        d=google.com; s=arc-20260327;
        b=QxFaVGqarjaSYMQZM1f9pnjuPfQ5s3O3BYF8F5NTJkVEr99haSRZoDI4La6mviU2kS
         z7E98QUHF5RO15901C4XVVL3yspAWHdwBXAhU0kOb7sQUpf9yHXie9mmx97DhSZgKR4t
         G1F17+ujH2cXyLKsbsdJXIM/l4CEKfhwxZ6ome75mMpEEKCKxTbu7yRx1FmW0/IaG7IS
         eMtBApiqbpwIu+weKqxEHp+LCOtil0N6TzD90xRrAL2HfbtOWbtJEINZ+cw18dscoUkz
         7XeNiSDzK+TAJJ1wHAj8j7szzH/+irqE7vBTECA0NapdSDDkQrXiylDaywJdOTpx4ZNp
         ipXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
        fh=C8PJdyI6D8F3hjM11dI4blkweLjw34RoGWI/tIiqcsQ=;
        b=B3g59S+0MoXC9vNNGgdm6iezZOo6c+Tp6kECZxU0XhtxZbO83FejMyrj6sh8jP/WfX
         398hH+1Q8y7OL65WzQ/xB6PrqZLZ2v9aHM8UvGoF23dfCgko4pxi8A5baqk6V2GFPBTB
         UZt8M8wxdj24Fw8aYWQcAt4kf4e+QXvayk9DZEhp7/wXGefofESvVL2lCOVqLglg3rtt
         W7Mk2ERoNaRzPeukVmyxOaRccjIXts1EFUCiUQ8buuOlCrGz/W4i08HKc2AArzidJlW3
         r1UnzX3ZqPddRtI0TrtfkjnsoT+UUydtMaa7jCBlR8S6l0D2xaZ8j5g+LdAzhEzli2LY
         /HeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727076; x=1797331876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
        b=HVb9ZLhl4XljOWReZIoYicKfTKzxf3oRWMmLBB1r2a00+M/+z7X3bpMAtFXv6JVqyV
         nLyT5DAxNn7q7jvBah95gU/MfEsjujANrhaPjz33fD+s4MnIhFvTQmoY4xoDTk9g4EWy
         DaMAy5IqSOjuaDKDuLidUucymwpp93CzIhJ/AB1PIZoNJloT4xxlOb0xImtW9xYgJ2/a
         teyaWkAQfzxvRoAk/YXgMsvkJ5fbX7tjNvBIQTwi6WtLvhHazRlBR8WVwSaNXDf8bMrI
         xJmkg1dwCI+2cyWAqy61oVubJQ3q0naQ21psvQiztgNppm3552o7yezynQ++Zzjib/q8
         O4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727076; x=1797331876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
        b=eAflomYSFP/DApfC615lQgiwlhuVj+kf6JcyrBP68nC0Tfybuixij+oFd1ONGrY6d/
         iFLcvsn/RYA8pVg7JKsVknffHRxRQhMIpL9Hf90Qb2is/kEszfVTbQ/zSn13W+DI1F6x
         aucxDA5ICHbsNnZ1Kuv30FeSVFRgu0Ml8brncDSqGlZTZ5a3/mIK9O/nkPlUXS+IAmCQ
         ys+TG/TttIKq99/agf158UVd37ji4byUNsiCf5YhEN8F510RS7auavkh4fYnX8zVI2pc
         1fw3HYHdWSAz2N62qTgudk/edaba1knPN/clLYhd6UO5dOQzsIK5VHC/E18bXZRrDO6a
         RdhQ==
X-Forwarded-Encrypted: i=1; AL+hErH/EIHDKUCFmZMvm7NS3m8ZiTuUZ+oei6DZ7aAKQVGIPIVVwugHnbxSpgHaF8l1sVyuM1k7bw6tJjKPuIIZ0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHwYdF6GH0wahFSClxcZEWRyWm+j5gBfIyfbV927LaiBb4aDty
	9WOL/uHqFSKxe/wDvh+Nz0CRUf/q9Yo97VRy2VGn24zkIN50W3GC+0MG1br81Aewv3hvvSyZKqo
	UNoSzVq+5+4ozzyr8VG1j+MeAHGliEIyouA==
X-Gm-Gg: AZFdTZfVpULxKqMa6BTHD5d16P7EcT4bSP88KQJYZybS+w+SYLh7DFeJiyahwtm5+2z
	CwXNlsndV6nY7ltLFx4Ivyogxxa/Vz5RS7oubZcOC4AKMDJs0yWraEKhPfPb29apmoTr79DvQMv
	n0Hjpr9P1gtuggRFuFNK1On92bzMvz5az5+HFZEKCfO9WX3L/bJqgI9BEhquG6bL5GkHZkJsPfK
	pG9O8viggw8i5xis2hJp0F1c6pb5hzWPvF6jBeF1D4ZVxvOH8HpzXpU/UpWhsFfUnvZ4d5DMxbo
	qWiCUR3cKDMjmUeYR6gaq4k/B0dQlRyEYMunqJFsmMqmD7utheY3987RRYHYSusSVq0Q1VFn8sz
	faETs9ibH2TyxrovK+oSowXVZyWXcilOfoUl3dYimjTIqoZRLtWvtGT9SS5+BKsqtfHUyBzyWkl
	gY4jAJxPRBBoJ+/IJEqCo/CpECWOZhQSDUBQ0qsXVxksDrdFHFZUWu+8zpTxO02kXxV87pZHR3s
	eHznbywkazLzK53eD3AD3J+/ZDBMocj3tLs07yhaVc8ahfcKvnwBEdYqpP6fq8LTNXJdVAj
X-Received: by 2002:a05:6512:304a:b0:5bf:ce24:38c8 with SMTP id
 2adb3069b0e04-5c38bb0a5edmr2852854e87.4.1796727076051; Tue, 08 Dec 2026
 02:51:16 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201195847.3692425-1-jfern@kernel.org>
In-Reply-To: <20261201195847.3692425-1-jfern@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 11:51:04 +0100
X-Gm-Features: Aa3M54qN1gZt6mtS6dDwntFo3xTxzlI6mpNe7_j49-WKbvqnBt3_WNhk136vF7M
Message-ID: <CANiq72neNHdfeOTNh0_moaqkYjckhA=JnCDf=hScdcoWCTqk4w@mail.gmail.com>
Subject: Re: [PATCH v2] rust: rbtree: remove redundant comparison in find_best_match
To: Joel Fernandes <jfern@kernel.org>
Cc: linux-kernel@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:59=E2=80=AFPM Joel Fernandes <jfern@kernel.org> wr=
ote:
>
> In the Less arm of find_best_match(), the current node was recorded as
> the best match only if its key was smaller than the key of the best
> match found so far. That test can never fail, so remove it. It saves a
> comparison and reduces lines of code.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Joel Fernandes <jfern@kernel.org>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
