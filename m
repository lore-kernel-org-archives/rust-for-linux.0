Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689425;
	b=sCqx7yo2rIAB+tLhSahu+KdgBtaBT+zBC8tiaQGaRsvEjWEjTMRHxXwEJvav4jxU/Nha
	 KXZ3q4QOo03LPiptSZmRbv4RK4mXWLLCk923GfMOarl7GTi94Oi2AufK4oIr9KrY7cMAr
	 m5OmrzMvMmqrDeJW3O3kMS0zrxiM+vfP02gqRjIvvdKJLCkz40c8TkzK20g83CBdNdGpd
	 FME+qqJm0IZCjbAKGRJOcExzc3OU+vGMx7ncmgWL/7F7YHgS3j6AHfyb/OIVIbPhA5tGr
	 rp/rIHvB0Sxxw7wZy9sGzimtV9llbm7OooLp0eacGgp4uMbTRb5ybMWxVDau4XU9Wuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
	b=sudmACWMu11bnn7CzyaOhPwt8WpHK8gqoivsLUxo/+ADMPaFL4Ip2dkMLkR4BoW0VxTq
	 wQrBsa8F+XIOSaGlq3B7vrJXFkZdcojLkDEu5P3fseshk+Fms4KeP/vzMCjvgbFNJERpE
	 n2iRLvNQyfwb3D4jsFiZfLED+7s0goBedEfLfHno4kVVmJ7S17AMqd78abOQkRjFIVkSO
	 24QNV9lTtbMTtbeWcwY7QCkyBMpbghquyPeopK9+6EnpZFKP3ANO6qV6Kr7YwVMAhZrSP
	 yaNQTDujh5uMzArAZGFtG+Ivw+QGAzCv0wPyldmj6gg236gLNVI2iDt9OxhxcUSmh+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrLmjrHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADEB606A334
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 14:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADEB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrLmjrHh
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c00c727a26so81643e87.2
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 06:10:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689423; cv=none;
        d=google.com; s=arc-20260327;
        b=FrGPQN0eVVxFGXK/JCaGe9KKHOuEaeRH18kRlAEXb0Vj3q8DwQG8QXCXpumny6Gxv/
         ZgSKyJInPYZuz83TtV9pidBHc+DqHySaYT+lfOJ9MP5OR8Od5Dui+zSVv5kyzHMJLDdy
         LusFW90xwhbMR3Rw6t3NCb0jWDBU2ZI+YLx9/4hT4BEz8voyyt1dsY7p4DdQ40ieCV8i
         yV7JSjxPgJN4HZbov595M44FCAWh/v+Mg/GrMhAse+dbBLFqzlbGEa5Mj8Jr53BJ5hJp
         jCEm4yIzuPSF42j8PHyPwHqQaag7MGJb6h05TSmo/BvSnx02xbyRNpwzb8pP2ZKdQepc
         KA+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        fh=UadnxJyM+ZWHvS9++mpcQnZuQ3OHduEsYfwpq98rxBE=;
        b=hlLxrQ9syky+6shoC8CqgRUfbrXKfh3lbxPeDUr+ds3AZ8CCJ6FknIe9vAEmYV7N3s
         8I68nSh2ib0QRes2XxdRtkjuLiBAEIegtelpnm4r3T8CneInKCvs+WBPpLBV7N00yLQJ
         GNJjbLfdwI4b4N6V0ZBMAKWi5GLPlsrtP0OPtFrmWVYcYh48MO5P54P9vN2ucLAZDZbZ
         JVDDQrKCa16CKgXo6KN+uvSGRlkduX6P1S4nM3zBPAgwCteYeZ4PlKfP+rWIocIrnuA1
         CfZkdyDUHHXMtDPnaPfKTeyzZ45kPVIY+Aib7+8Q1keZZYWxjE6ZuUoJxq2/vIDGX/Xm
         bSGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689423; x=1798294223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=BrLmjrHhB80/JiutDg+ZdrvZSJOz0QwihqL12L8YeYZCRuRtNP8iYMCYPDbcHc7fNt
         KxJ4RvZWcUWKgIvnk59nF67PTQXph5GVZlH8MRiagKhGnZjEeKMVMUWutHQJ5WzD07QB
         UvhHWWpxdPazl1ukL1EsY4l5hajulOj7aRORDKBJ9DBfLapHAwIWwvKmCe1tb0or02s5
         IM2f05vK2aMf1wBbaeYaX5v3z+NVBN/cxprb3CNUF0cxE9nPcsFvL8OBHZMiZ8ZeImzP
         Tgxg7gSE9QS4fCR2khkaVBp+Bam+90tyY1RG6U1Wl92kSm2fw23kti/VafUD+hY6a3lc
         XbHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689423; x=1798294223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=A0hN8YM9T8o8wacxw8owUz/Shq3VhndttBJ5J+rw7v8Zy5rVvZZAHJA6/ZZvBp6Ae7
         UY2IqDm7zaERSmeJNPQK+WjIIXvCEYv+OwwjVajTSx5m7pcJnmrPOmTlDcxCp25xYTnb
         VjLBp6Xch8DzhS6QZj3UjjPrCxcxkK/xAUIICjxSDCELHsfVbfU5LZwkffrQuydAy1/W
         l/hXA2HwO+PAZEJGQqyViXfqvQ/XpXgUkzAG1JXwMgZsKe8Edk7AqtuSa7M7ityT3Hbm
         R+8u/JEfQCKL6AEQSoAfdL3q0z425K3PsnSToYyDTPE6CxlSxL/WRvZDETdwn1Dr8uja
         K81w==
X-Forwarded-Encrypted: i=1; AL+hErF+XczrH7f3/qxdrhhp0QuMQqrBt8g7dPrQyZNnBewmQR6Rr/XdPPvSQ0QUFoJ1hPpuoqH1ClCmtDiNoo48pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGC/OluB3PuV32REF/omHhHZWNAqnyqLOBrWaWATs/tnjAA8Dmi
	F2OHTnKq47PcPA2gSFbFbZ1/9q/M89gxg/jXIMm/6THKeET8abnHC4rCDd3mlRzwXMV8zBADnB4
	8xZwSFWOiUXWNmFbLrXcGyo8HAPMEDlI=
X-Gm-Gg: AZFdTZdW3rXbirfOHjmd+O6zG/WZunqrrvFncxTAjqsbSn9SaBbzRig3KWANrPhfgRS
	E4jI9QXCI3JQh8IPXfHPIZ14TJKWT7ynXr+gyMn1/zE3QTfI6WCl6e0+spfc2TmUP5vo/HJqFCF
	JtmzR126aEOr+ZID/APcc9smGMhPr2jf/01Lmn/gio5F+YKK87RmGZA3gunOTPXkmdO7Okpy4yj
	HxrQs/PXL4Bgv4L5VfEusgDlTdl4nBZulMLMtZqhQsi4GGMhXq+JEeuTcIIqO3r9URaigz6hEwu
	wLvz2dewg9CMrhUc17SxUuCDwEvsp/iya6x2y0LvBpTMG6wi07fBXVp+BJTBylQZfaGxA0+/jix
	hpg0C8AqDKnmbi7Fwh7TR+1SlddCApoAUTVNGzJZqbzEAsTCDbG9WKbsfOCUmJvPj1N7nUzsbJO
	b/dYXoh01nfaE096q63sK2bExmBYpfk2ipsBEmmpikXV9GCDwFOD9yGvwyjVi084RTtNJsMdCTj
	lAVUQZ+lH2IFLiIOFfsjhPwH2T7iXPLDEHh/fBmciBvy+tbQ/FGaPbTujCcup8MJE5Fdgbbpilt
	rUmv1k5daGX9pUBf2XTuyaWVn6xYmoxwrorQQ1xC
X-Received: by 2002:a05:6512:6d1:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c580aaa3famr400657e87.4.1797689423110; Sat, 19 Dec 2026
 06:10:23 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
In-Reply-To: <20261219143723.1b5d49f6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 15:10:11 +0100
X-Gm-Features: Aa3M54pOaZKQtMqxlMf5XmjCNnfmoC3JgOkhpCdgMAzdKf-3r_Yd2U0gdQo78t4
Message-ID: <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:37=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> Why are you replying today to a patch wrote back in May? You should proba=
bly
> just send this as a separate patch mentioning the previous commit.

Because I didn't know if the change here was intentional or not, so I
replied here and if it was an intentional change, then the patch
wouldn't matter (which is also why I marked it as RFC).

> Please ask it to generate a spartan concise description... Otherwise
> I'll need to ask my LLM to read it ;-)

We can definitely move the alternatives out below the `---` line, but
to clarify: I wanted to keep them in the email at least because it is
a bit subtle why the others do not work (it actually picked one of the
others first which didn't work well in certain cases; e.g. the other
renderers).

> Otherwise, adding a reference for each maintainer's entry makes sense to
> me. It used to be like that, so if this is now broken, it is likely a
> regression, so a fixes tag may make sense.

Since it seems it wasn't intentional, then indeed:

Fixes: 11bb115dd5b0 ("docs: maintainers_include: add a filtering javascript=
")

I guess Cc: stable doesn't matter much since probably there aren't
links out there to the anchors of stable docs, but up to you of
course.

Thanks!

Cheers,
Miguel
