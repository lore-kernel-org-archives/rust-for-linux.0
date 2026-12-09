Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817277;
	b=Vkl0WfTzANTuGk2HXO9W4x5usChr6fmNcU36XNKMHwrjbaUUh5Zni0iC1fjZ25OayF0o
	 oksnH5HV75Wi3E2RyKjkqUll6V9TtqErZzCPEOIu8EJ7RvYIWSJEFBu28ymjwzczfOlG4
	 LjuW9yyRb2tQsfXqaM2RnNgdWcavOJRQpO7fCYKP5kBQu4UykktfrdHeO4LAw1+LIS0IS
	 cw8qTKigAhwQaoUNVaa//Bcm988LNpcNjXCvD7/xPBisS1tYaGSHICs9dJHkrFq//kQQT
	 CiKUftxzMCEwVlb/rMz5s3kWuM4ysgQsesxA42Pj8gZhMElJ+fGlvRPkxIdK5Si+KEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TQerldg9zU3kRwBzYbqAM5Ogl2LWHFmHMU9Z752O86E=;
	b=rWbuiMQAPnL/MzLIFIUnDj0AdQuhkOS5kZoeKOvZBVFB2WqLiqWlwGiUzvU+luUoIKpP
	 ZVrFcE3c1gmS5Becf4L2FIQvhba9BRcsLIvmmYEIo07MTuUPYcqXCZqk0n/nO4deC3oo0
	 X9gxH8+lE8iMsg/R0nA6tP5s79urHb2WRQGTSW/1sv91zJ6Hq1HsO+vpT6zqEH20T+oCw
	 7mZpMymfwvy4evpqx3aHnL7sYaeSINFzSghapJ2nSCBLydkAJSijuJlfM4jjs2Ts7VG0k
	 OxRE1Nm49VWlY90q2wYGZpsTFfDOShHhx0HmPr6wb9R5t8+hnt1Z5kbwz9Sdo5cQ3aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYv6tn+B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C398B606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 11:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C398B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYv6tn+B
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3af959b569aso948121fa.1
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 03:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817275; cv=none;
        d=google.com; s=arc-20260327;
        b=nB6GdCn6Q6LhGZ+cFskLOKg7nG3HcaYWBWABLq759y+lDBi9ePr08Vguq1TJDbC9j4
         MHBBYZd/0vi6yT/s89G0KuESiDPnvTkHtdfcVDtKLbHVmJo4JCD8RJVYEQ42p4RihTaG
         nkKv/p1P/XrxNfhByxDHd3BzgA1pJJJsq/E061bTVmjgLvCRRA7xvlFEqSTeR1wIUl/3
         3NOKLDbkJq0LaCCebhkNhW8BzrGwHJODWU4Cw60bJbJ7Uq1SkGJaUhSHxtVfg43qs7jy
         HUJYjWk3148t2p/C3t8Xt6VQ/OkEBNYf8S9/BCgZ0ypRUbuO77U56iT+zMj0fl+nr7tR
         8yPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TQerldg9zU3kRwBzYbqAM5Ogl2LWHFmHMU9Z752O86E=;
        fh=QmqgdFZHtIN85l249XLzDdXaFw+oqUzJMPNa8/AoT3Q=;
        b=AT8YwDCmfVou58BvgEcwMxepkw3Jh3S6GXJva2Td7Qr+1upfRAXVkqfA0kPcIhjae0
         hgXByJgfigm9VzQGW9bLZsDOhM0SPJcAO6PnpiW6DuyqWwUqCXQlv6Is9ZvllH3IHW4R
         Gu+KVZ9r5tSscod9b8nW9Ifhv8smSjj1rmQjTo+FQonT0DMi4R2IiGOC56RGLjLd5ORL
         yXTbB71J3fwvGbxcEeedfolzDfOeuAjOp4xKVhzkjFfpFnBfobnc81xulDlLNQfwMM5l
         0PeUTgSOtPxjl1QfAMFyR4Ja11HG6LEuG088KD4wi4Hw8jF2a1H/pM/RTO5CJgQIgggz
         QFkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817275; x=1797422075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQerldg9zU3kRwBzYbqAM5Ogl2LWHFmHMU9Z752O86E=;
        b=XYv6tn+BWz+GR7PYtlxcNK3dsQeQLx+3EHwMzyuV9jq4Mu0A4sNci7L2FGo8V6FGNK
         l+o+esXhkGwYyrweA+fjoHuo6ZCD3nAaYgwDwAmL6TUce2Y8J5b7rMYde5g5jtfFm/tD
         sooFWKXjQBK8iwARYC2MdJBKzSC0ocbbeHNZxZU4K8F6ePfvl4z6iZEmJhrOynIaUH0m
         pxgN/QiPjR2IXYOF/bGQuWvxN/hDvJRjjH5V64fdM6mD2Ijd5KexBshsaDeopq0opGGp
         NykzxW+vmj/1TnmAoeUA819Zs94g9XY78QdWGusRDA8GFpp74dBzGIl8zGBiiwMoyRtI
         6lcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817275; x=1797422075;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQerldg9zU3kRwBzYbqAM5Ogl2LWHFmHMU9Z752O86E=;
        b=wpFh5U7bNdVANKxgnogY1I1MnLYIzYTbmYpfbwLIj/y1ZkSdEgzhnVVySwkzkdrZ1H
         fWzUOb6AeLzmyyEv4aXUhxfYA7T0BtLtC+zC1tgzvgmVS7b8eqjhKtwzusGI/dD6OwW7
         Q58P+ApPSIyGmTfMOlO4zXv5N7L/MwAuYCSlYl3ur2C5r+MPNQgel6S14okdzuAXRKEP
         y1gWdPI+1EjFRzzLN51f2fxQ1TRUq8dFXvbMWHusO5H3POKH/mJ/hohBkeVd9kjiSDMw
         MxYjr8v2GYdaZsfvG23Ui7hmwx8jUE3ci4ccVPdyXYkEzDvYyEi920RsWn4IZdlC4Nxy
         XpEw==
X-Forwarded-Encrypted: i=1; AL+hErGWmQDQrY0IZjvT96zxLNGYkWJ5gIgRpgMaPvmPweOyzfYhNks4+c1B8Zu6RagF89L6ViLgWyVKG2MJBUH02w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxhkXJBJ0fG74xymiqmywXod2HUA3wpPklwTnCHGLLGmCHetgC
	BjN7YUhbud+2c/2AUCnlgBLGEYCSYK4NLIVlbCA6N0eHv+nIDKBopAIVg+7LwJO2QeceImxI7ki
	jtZNHphQ0cKpP2zoFz86Ov1QQY0wQNFY=
X-Gm-Gg: AZFdTZdmJ3AGN75bBdOdxmx6EyYD2xUrjjUeG/1oJupYY/EEmJN4dWdkZM43IA5YWeJ
	Am2FsQAh1hvJD06g6MiCg65WaFpKazrU6MmQA7nb7j941Fh+nEFMI/V1J+Y/Q+L6cf1jfsNMpvJ
	oaD197rT0jlqYlhcQcwTjHustUau2IcAbaIN5lJIMQOL5vesvMcqK8Ts0SUj4ixMf6uDI52oz3f
	6WnhmUxNx+g2vLICJv6r9010sQHEsk30tWYsf8udh/oG1r0YhCQaREWSwu29oPA5WpF53fC8PAV
	iie7Cr2KXph/OjjHCPWzUMdZtWyFoP434kRtnOl6mkpuzp93lGg+FCLUb3au5VdSrhY9E2sKsFm
	fww56uc5soP9apf3ll8ADdx88CaqCWPNetC6XhAEx2imeDYDV9oC2fvDpubXHdtoHO2hdmb9QQ+
	26q4DX56L6uWdUis/2GOaVYAwD7KmNS/4MBE6ikFVuHEIwbNBQwW4eQI7lhLWS92ccCwE3Igvvd
	Zx+EEzvZwDXjUuzzv3+KeXgcDXFjC0PHDnywu94zcFWmUN+mn1o2euCkSkDnEAFsoWyvUjM
X-Received: by 2002:a05:6512:39c9:b0:5c3:9015:772f with SMTP id
 2adb3069b0e04-5c3b8487449mr406872e87.1.1796817274248; Wed, 09 Dec 2026
 03:54:34 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208221032.3473486-1-tomo@flapping.org>
In-Reply-To: <20261208221032.3473486-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 12:54:21 +0100
X-Gm-Features: Aa3M54p7_GFrDGbyju9JvOpZGbdeEKPezrYyVKMT3dPkswnD_VY4j0izyTqzg2s
Message-ID: <CANiq72nwo02QVMeMHzivE+GqUbLrWrw0mUSY22qV4U_-4aUkRQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:10=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>
> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
> and a KUnit test.

Applied to `rust-next` -- thanks everyone!

By the way, while testing it I noticed that in x86_64:

    for i in 0..3u32 {
        let r =3D kernel::warn_on_once!(i < 10);
        pr_info!("{i} {r}\n");
    }

warns three times, since the loop gets unrolled. Perhaps we could
improve that by generating a non-inline function? Something like:

    ($file:expr, true) =3D> {{
        #[cold]
        #[inline(never)]
        fn f() {
            $crate::warn_flags!($file, true);
        }

        f();
    }};

Cheers,
Miguel
