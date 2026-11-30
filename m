Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041954;
	b=eIs8BB/5DzZ11tylPxa63P9kKWzQt5fsUMe4dM2loryPUGysHScUX6ie0Z3PjFNxrDpH
	 ksB+lpwH1DnMbOwALiG5wDRcgjQJD1EWKufgKE/DLygisSe2KOQdn6Na2OEtcN9GjXsvL
	 pACUleX73eGNQnKrHBraFHXs0M2jDbDwrjyaNPJ5+qO1Nkm68X8S3EQzwckz0mH4s9XYW
	 t0umCFYidviDCNZ4nwsmu2eZ7bLFMFJ/sKyiUT3aupnCK+ITGJTuhrUF2h6JlUAaTvRkB
	 8XL5PYEBBMTYCmLj5AjTSQsGjRmFarh/0IKQH1+xkvHIjffqat4BPSD+GF75dznB0Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
	b=dmpAtc1ZxSzNvdN0HJC7giVJdQXfa+YwC1K8k7T8Fx2ipUS3a58EBsdKrULaLLCpsiuC
	 2ZCMVqcXAX2Sd+rWYI7Ba3QmFmfiCE/5RvkrVY6VouPkSJNbJSJIzFuBToStifQ/xpZQb
	 mQzL/EaGfUkFJMuKm2fZPMz/aLOEQW8JZnuR7H1Edjx/m88gwUABLWS6UGsl+9wQLYfTp
	 tESvgaax8Hut5LNAs0s/nlHGIuD7IEYZeIRxqn3Nzci6hdtJN01/cdej+kjz01pS7Wx9o
	 RgaFJaZLDEvno6kiuVU1UOJqL6SH1mcLxPvAwd8LiNU2cW2AVrFWJ+BpM6z2qlkF90w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkkheSUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F08606A68A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 12:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F08606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkkheSUa
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7070640f8f.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 04:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041952; cv=none;
        d=google.com; s=arc-20260327;
        b=dBkKZuq9o4NBGM9WpWBPgXM75aTooGrsUhwKihL/2+4g6b9wCEUXqQLY7h4YbPxVCh
         eHd7WsFLk65jUY/iYEXBoMujBJQmoLoMtLgh2gjZFtufM+KtORWe8jtyrFSfoCJjTzuG
         y7N5OVkKel1MAn4pCODm1aT1BJeO7Fd/1kSsU3IshmfVQhnDpAKERkqYoqxZcjZMRg1c
         /GCzSC6QArNcDlNwbgSpT/5EX24wfq1yVjWzNyEjhkXvF9gUBMNmBXBe/BN50GEEpZay
         Rie/fEh5LMoLSQGBJXECLBHezFwBm0lEK7K5T1OhYVx3GPM2T4RXQ0YX0wT+ieCua9Rs
         sHwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        fh=yGweETYhnYppA4e4H+IiYfBaotxJzRI2BdlmVY42qaE=;
        b=H9Mv72sJ+CJs/3hJ8xOYQdd0ColTNIDV2Kg4Jq+Ubji5CrQXeBZ/uROP/3DPChQYgm
         t1mGxtEWOjVz+GTX9gx6qvbKHz1Eip0XAUlyUeuXOryX56g8XwPMneW+Sltd4wjnXnTv
         h1IRorQlFWnE20yjY65qO1hrE+qL8XiKxyaW+1AF/SZBNj7IrbUhxRaFbDzUJrD+BMw8
         uEWqMCQWoap1ky9C0zK53ODpDz9GOeJMWi9X2llG+7g5hLw6mlnfH0d3OuL3GTTYBZN7
         1aBMWWH82opA5Guuz2I65Go1DCCXdS6jEoJQHkegddgWKga6iNd28SwHo/GC9y+ETGn5
         weqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796041952; x=1796646752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        b=kkkheSUaRtYmp7AxuyO2dres9j+elZZBQxerZ4RQBkEMr9rhDOMv/BlsquC28BddTK
         dOPzAOD8keOuDektm9OChi7/whRs9ZcYPhJKMK4Pk9/UYfo/gcEzlZnBpbpAPX7JHYnh
         mrQ2wBGDGm1rqyX1Hky7k0/9DMn3FSOcJuPFReu3LfRwl+WBXV3b3tyL3UfYXYMq2rQH
         OGT5iMD/0KEtU+aVtiCizI0hflJi89+RJoN5YCQPHuHpnGUZoLbIsPllW2uublW9417U
         jFGwtXuTwjTHA0BQp2Tj++4l28/S4Yj1DkTn/4v61ormhMSOKm1SemkYzpf0zuzEfnN9
         ETcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041952; x=1796646752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        b=Z3CXfSk4Wd3PbNpWQN9So9CkMjGI5Ek6sRwel1U63I2QbtJ6GezAtckWtVSYDFQpAn
         WLFknr4I729/mxlEl9rNImEa6rduyo6KnFx+Nd36dKVHp2cN+LsTeQYJpN2/vKMcQW81
         E7Y0kwBIKMOtLvTbQ/ln7VAKj/rK9RijobsG5RR7Ni7AsaIUWuVvBErUery1z6+K+IuZ
         EbzwXCZenyJjP7sBt+7kwLcOodzXwK7CZNDb++AVS/SSBPoZPd8wfXk1nsXVurLDVAY4
         ePN1NhURWg/4vM2+zTwNitG44jAET0G7zzXTC77DjZqmPntz/UR8R3479YTpP+wsFA46
         n16g==
X-Forwarded-Encrypted: i=1; AL+hErFED5COTTbofumcfkNPqh2nh/0jAZPO1fixnBkPHlJWKo1ulOx0rUmxmeNuAdMU+pj0fzCAn8Jv3TZBYTGAtw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vop17mXm89fRk0e8bvUzHEWRcm1iPQogAbYSwJoD/nwBbk96A
	x2F+nw3yeln0RDk4vHdC9AaSeW3ncnq3QS2LwADGctPEhe5HCEQnQ/GA6gXBv8jPq/AC5MxZafx
	g9jzct8XaGk83gMhYjuFGwXlWlbrJkT3uoHrafpBB
X-Gm-Gg: AZFdTZeKXe0apcfEShoIFD7ajiKCj12+ZUniMoIXFSMtdMATZKGHOx9WEhScY8p2jJL
	1mDGzb135o893HkUZ1bwHydilkjuT3esyBiP7Ls83QavMhwFmlVfio9MUpX5TWowPx9ytowsSk8
	tn9us4D9z3Al8HyoRmZ8ZE7z6tEJm2ruVLso3eMc+3NFijbTKorAz6ZETkgwFgA9+7/4dwq0Pzi
	9Vv8OqC8PgbSWD7a8rcti/jnxg8UAZRGDY2XI6V9+7hX1pM7DIfsgVhv6EJ/dgy2dmqUU9AHLI0
	PCNy7SrqcYbsxCaaqDAPRHyLxm1GGHwTHZdavi7gyUSoZsKg9izL4HDwLctvK4HBBzQPCLTNbF3
	vKpuZo78yyKpG4WGghALgAlIwduVG8DQClgHoXZfTCTPtWfj0ect6gLyO5LbCanXK3PtVC0fB2V
	bO4fZAaqb3ueYsgZEaMXvabQxQ71zYhv7euCnNfhD+zy/Q
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id
 ffacd0b85a97d-4aca77265d4mr65228103f8f.31.1796041951490; Mon, 30 Nov 2026
 04:32:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com> <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
In-Reply-To: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:32:18 +0100
X-Gm-Features: Aa3M54pQcB538YHINrvrQm-26deiqY09De5XfAGHy-0_8gmWuxcX67qZ-JoosVk
Message-ID: <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:48=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com=
> wrote:
> >
> > While teaching the Rust for Linux course,
>
> Without context, people will not know what course it means. Maybe add
> the company name?

Yeah I worded this "my" elsewhere but forgot to do so here.

> > integer, so it's not clear what values about i32::MAX would mean.
>
> "above"
>
> > This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> Yeah, I am not thrilled about having two ways that look different but
> do the same.

Well, I don't think the current behavior that has errornous behavior
is great either. Perhaps we can just return Result<()>, but I am not
sure if any DRM drivers actually need non-zero return value.

Alice
