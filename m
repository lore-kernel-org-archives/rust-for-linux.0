Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798587365;
	b=PAMj/h/y+8vyvV+QhUVN2EApNvnQDPtlS21GVPzpTj4CLJ40dmZ4WhKQcu0pP7qbIIBm
	 E/d51iL4lcswiihr4odiBlZ6xuOoAoLfPy9FScRbQztv2VsZCjgHmZW3/VuYeB7/+/TJz
	 hOeWiO+cyLnMkv6DFsclY/ES8bE1IqUB55sltImWA/spkrGAWV0/PeRJngs+AdiZ2UlMH
	 WnOVe3EOK5HZ0SpmoagKehNEUOxTuFqIeFME1FX9XUfvprJvJ/wdLybG/SBMRUvZiMXxQ
	 CcPxreXS9yUjCh/DG7V6llRbcpfS8Tv1wr51rnG5xR47+BlF1IelggSIho2ZspP0GXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M5JUkLzgWewu2Dy3Gt39PQVRvS5FIr6Vy9m3fciLbgE=;
	b=1bGVQpMI8JTeAJbF23I0ZbWVcW22a+okLSO1uKZH+X7R9VA6HRzotz3lMDTfMlRcfCLx
	 Uw5hDHL7oQMFzStg8Sy/vPoCTPESLO0r4cs6Ek6ft05k8OyEPZRfNeXKb7NkqHXKmnltO
	 wf6oHE7kLVR1SjPFVBkJYU914IUFrja/5SyQ58XNUpt9g/haBlFIef6mewNeOdsRj/sz6
	 xP/koUNAvaWUcvot1PbLWZHf6e6OqsMe17vmwKDIF1TYdcf99XSi7BNT0yzG0wevxCC+s
	 HFhNxp2E22zLbEA8qF988ZlDyDEpniwrU1EOdwTumV/Ghg/SHUINjlHumc/z/81f3uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnUdMfh9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B1D606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 23:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnUdMfh9
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso1092887366b.1
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 15:36:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798587364; cv=none;
        d=google.com; s=arc-20260327;
        b=Bf+862ZAqCmGut1+X1n1Jjx9LYKdpkTFGm/i66VhghjpbrmKCEmrF13YHD6kkl0ulB
         83Jf76QUu6vQ4+R+zJffB5e73PmAFFftpx4CJjxa2FyUz3XcwhvbtEHC9ht76KXoA8Wk
         zjyVpECmPq5XhGz4Eb66dm/UAq1TG86HtMTuFVyVhJBXaD5mdaROT0j4nlldM8GhtQXv
         3Lxg5DPx/LnvcgwGdgXjE8EafioftZ+kWKgQkQeSS5DqO7hmgv/tbPjddg1NUACDEBky
         5EK57Ws6JlPi8nqdgTM3x1hRrLQDSfX1rjW6h6r1KsgoI8oLhIFyrAL8YbCFCDmyNxjn
         GX6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M5JUkLzgWewu2Dy3Gt39PQVRvS5FIr6Vy9m3fciLbgE=;
        fh=6pvtPnn6Dri7gCK7sQH/sbR+QSUOOXFK39sHYJAY+Go=;
        b=mNPmkYw5V1zieXIhYrWge6cBlZwPWI2eFYVMenlG/29IY+0x/5zz2/12uPRiyHnj/t
         8J3zWmAN2T5XdQUchJet0QQ9Lx/GuQz2zE6VMRtrE9AQFYseeYvZGDGf+v80raoIFe7m
         liXMxMmQQ5MR/ZknpX5WEcc5CfkRPOc4+MMJKA9L183eZkZvgF3BafAzNvOKSuwCO5z5
         HZUDg2uAHSIeO5BHRPgv7ogIB9h8lhivMsZc8jNhzKmmNn0tCOj0/EuTIAEiCtZiVuvm
         LyFlbj1nB580dg3hDvuCT8uttO6cQzX0M2Fyx1Dm9Ry6RHdnpMU/9DIOve3enRTYOk39
         G/nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587364; x=1799192164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5JUkLzgWewu2Dy3Gt39PQVRvS5FIr6Vy9m3fciLbgE=;
        b=VnUdMfh9lxJ6wyNGzh9A8CamO/qXsub9oiitmiA/EfJcBHa4w4WOg3dpl/5wXx77MC
         ZnTLCNBvUUi3sqESSURmouL/YEytgEhLzqgW7GcGMAf1GjetLuE/cshpzLhT+DtOludU
         BLwF6B31+DXAMWRSGPNtRdoxg5ovJeHzq0TooP4QOEvDLFvPRHycxEyqhqRR4KQWL7xd
         J8uhYOArFrLPE2eix+WYMfSrJwYTDiOW7hCpaTVkxgcNd7i2pBARfkH6qHs9hJQ8vIyR
         Inxhe9JNRJZ0c8zu6bKPmQWQ60wfcoYvSK7TdzKfnlIZdBIUDaLz8FSl74WO8Dve4XNf
         gxhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587364; x=1799192164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M5JUkLzgWewu2Dy3Gt39PQVRvS5FIr6Vy9m3fciLbgE=;
        b=e2oYapz+XQXN7ulNJhvFhaElJHxp8egKh+ZZ4tRSrp47Ol2Rk1LK3v/KGAz59nJIe0
         CgPREtxp4AarHDrAsgmMd0JiyoitLxyirXK1Ns28LP2dz/5f+kH6fFVIgUof0ME1TAX6
         LxZFSXYUyGoEXgsDv6QMhRyuT3wpBUmQFJwlnWPusv+Cd1VVwh7dmXbDjH9pHMYyZqri
         /rqvN7EH4WKWLpHB/+D0tHK2XodgRIVZpeP8ab5zLMU6VqoTk6t2El05kBE+Bto3stNj
         DUGOYkC75i0XjRKiIGOGu7QpZ337YpULdCjlXvWtxIwRPN0F0GfALJ8wuvkr3X+tzCIq
         pXJg==
X-Forwarded-Encrypted: i=1; AL+hErFFXvxHzCRFHojSf2AGj3vrU8HHRQd89MtoFLSkAzu8W4pZK0x8rdRbYmrTRU97WQXrJwtzX72crzT5D2BfNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZDJakbefaS0XVhsw0au6DR2XBMbPSSqmoMIArP8Li4/ebNynC
	f9qUvCdn6RqrmTtfY6WMhGDw6vxqBp4D6ORqq4Fmf6o51GQN6OiKit9jjEg63F8fgND1qmDFf8+
	qL5EEvoDZJSerbv6+rVZpJtWNli+/3Rg=
X-Gm-Gg: AZFdTZczdOQk4IWcqfsweSX8TM7ARABCdE/2Gf0Eg1/uoM2pBoEaBR87tQ7l4B0865N
	6cPOycSYmNfXgzIzLWKy8lpPwG8p3cgwOQkW1FqMfTk+fL3axPfWOLB1d44te33pDQdQGKZ7YY9
	PQ6UQOdS4+8tc45jmeW5NTdgPEQW2LrJE43/6xV4bYEYC2RjzM9pORNaadMMkq2M2MIK/9Vbvpk
	5IJ3bWie0fiIr9brYjScwu5Po/1LZMeLc3VKMJjZqanlOCHXk8qDHQGiShfBjdsqN773Dm48/9P
	VsbEISJWMa6GjYD+9mNhw6kvcuttPvNduhGbO5YizJiWtxDLvILT3nvoONuGKCtzWo6qQB3hALk
	uyDPFAAA1a5x9xRq5p/daCf5SmvMJSaXkaaf86bqoWBIu48kPeSC06sdS/PwGNSartT1GMyiy/Z
	y5SbHA81HkG+hLh7ICzhvFnpL9H5DOIi6XXrRMqaX0x8rH
X-Received: by 2002:a17:907:3ccc:b0:c55:f3a0:42f6 with SMTP id
 a640c23a62f3a-c59ea7f8407mr1452889666b.18.1798587363842; Tue, 29 Dec 2026
 15:36:03 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229145825.327418-1-yusufsalihmamur@gmail.com> <CANiq72m0oSpDFdiLeA1WMF+WeSaQWVwg3i0QiQRFPLMy1UWAfQ@mail.gmail.com>
In-Reply-To: <CANiq72m0oSpDFdiLeA1WMF+WeSaQWVwg3i0QiQRFPLMy1UWAfQ@mail.gmail.com>
From: Yusuf Salih Mamur <yusufsalihmamur@gmail.com>
Date: Wed, 30 Dec 2026 02:35:52 +0300
X-Gm-Features: Aa3M54o6XOewoSKA-wK8XC8kvwP0d5lHFpSXCa_BJQif72tEXNhrxGghQJBAFfQ
Message-ID: <CAM6WbjR8x0QtZUeNCXLREsAtPtkdHQ5A9b6+EOK=Xxrt1Z0ZcA@mail.gmail.com>
Subject: Re: [PATCH] rust: mem: move `Alignment` from `ptr`
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 00:05, Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
> Actually, I asked my LLM, and it allows us to remove about 140 net
> lines. So I would say that if we want to do something today, we do
> that cleanup directly. Hmm?

Thanks for the quick response.

I agree that switching directly to Rust's type makes more sense. I
assumed we had to wait until the minimum Rust version had it.

I'd be glad to do it, unless you already have a patch planned.

A type alias in `mem` should let the current drivers build without
enabling `ptr_alignment_type` for them, but they couldn't call the type's
own methods on Rust versions before 1.102. Would you prefer that, or
adding the feature to `rust_allowed_features`?

Best regards,
Yusuf
