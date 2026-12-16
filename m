Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438904;
	b=dyGPXBz0s4G3WWguX1QxbDMsyNKu1aqworLj9f/I39oE3FH419TEmO62lemxLcZmBpZ/
	 Ojtp3z3mkYAitD/n8DBeBMGimhkM25i6mddIrGJSgJkXyziwEEoxbHCAfGCKmTOa6GyS+
	 CIF5RDC6SUSDlyHMgRK2KQMmUQFfqMbIZaePhXrxJJlQuwn2u08v7FBI8PvMpMbu3Mzws
	 8730CSwFDolPdR2S/8gz3U1/sqHV4yVTZVsJb2x7aUwIlQq/LSJg4iUWApWAPx4v8kiPv
	 bBU9zL+5TvTLFmTCLlq7O6eH/e2O8b3wkiK+k4MpJRvD/UJzCbBjS3j9cI7XtlkfLkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
	b=LjBBsgFK2xLYJrrhOU6qIe4WkuIU4CIvdu3qeqewT5brU2d/u9kAEr+Pyzw+09kUzSK9
	 jBVndtcy9rwba36pofM/pLpO14zV8Y8hTTGDh/D7dVtzMe/iAArrOfuvUXka8KKmHGqfR
	 fipHdX/PawXorYSl8PUunqk8XR1ESmYENMPPSId1EtYuQLj+TFicnYh9Pq7v+dHgBfx9R
	 4o2vFsAQq+SxJSAXMVeiKpGaSnQj1BHrWkAwIPjUAGGZbaaoVN/X4lODOf7ExmuZAeEiL
	 Xv8/iJWDDvrKmht1khQEiUBfk+qv0NIrBbJuu2vy0S3cFIpZTj2i42WQk9iAMDzAhAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD7NM6vd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF50C606A322
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 16:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF50C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD7NM6vd
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b89ba69c7dso1676751fa.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 08:35:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438902; cv=none;
        d=google.com; s=arc-20260327;
        b=ZcjR0w6hOXrasWnimQ38LEK2rUIeawUNVL9dGM5ReQZiQUibRrzkmeieDzyOpEkdQZ
         WBkbOocklMzVVkCdJZejJxDID9MML7n93VqCmJ+hfSiUWUFty9v1w4AXr/QEd228cPN7
         QuWoeqZZYRa9SD5UJ/HRt+MrwQBAL20UyPZQAsu3fRs3Iya2L5g0jxabUVkltyue4Lh2
         AsuGlkuJwrje9cnG77ciJRXgjs68VKWDFdCGsiMpdb7l7tULpiwSmHg7AFI7DuNtARNb
         xNIcqxTfWoiq/CsGCKSykbdIphfAeVn0lI7zjkZQcfs0SoSGpmLeC4nhd44Gd4FrauRO
         Hgow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        fh=naD9UaxrvR8leJEk02rqkHgBRteg4oVjzemIdJq5nXQ=;
        b=dUVqOlAIv3W3lz23II4cR8o20kb9eqp4ChYQIvifm5PTZvNNotNw2i6mgYJb2MX7zo
         bRTA3XU+OaBqGZtAas6buj3uVJtTwuWx/5Icz66Hdjqk+UD//wTkawxhADbv5uMreOPC
         Q2HuWt2L83XGcBLLBTfGEKAitEVX9JUJUXNivgUtocGPTANNTqRyc4OTJZh2W2hBRlGx
         HwIn6aKWERoSynHkXoR/q8n9S1OosfROqW2WNhsV2JtPQ4K7FH3iQcimjjuCJA86YXhf
         E5zVIon7UCjDspXdTeliD8zYRB9SQN41fNgMcARgupEj5v+AWOn3cOZJ+CpCvcyFmojx
         HBPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438902; x=1798043702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=KD7NM6vdZ6CGjl4QPcASX979dug3oy4+zsdXydPbAycxjTTUIfxcpcdTwYgbPnk9dg
         mWz+V8o+gOLz4h43k9OlFK1GNtnA5G/VUZlWzw9i4AM9LF6IWE3wzfkl5yVaP8RoA0zB
         6ziva5p4W1UoSwWHSB4xSAfjA1vGnXQX+Jk/5r5Raf4PpPUmKQBv2vjNbpfperMAghRB
         QFBKx/fTdQofMKEZbFvhh6BlN1swhjZpBgcD1BdBvtLXKitEFHF7G22tXzM4/CiUeBrB
         xJKnEAwHn0lQ/FAu7zeF9A5J5yVp5drjWFcwkzOodOs7Vdx6bRgB4s8f9X+OTvxBP7aa
         A3rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438902; x=1798043702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1KRK4Ws332wgG4tUophZTI35BfxvwtGQBqmkWFSZK8=;
        b=h0Bg+3OwOUrs/Hnuva3600ueUI/mZydEQ7ECUaugjtlFBYofuiVgfqzsFWS/5Nk0NY
         s77Gz1AZHa2/U13HT/h3BJHUi0G/8y2vcrH0rzttEVcVCz+/tMTYZFL0vLqVoE2/DHKo
         Le3CfC8Gv4yBtPWTkoGlAehI/LumSL2tB7K6aLT5OtKeIv5MxsPFxPz8HyBKJl/L5uVx
         7Wr5S7vYAmIFGNnRpPNrrKVdCQjREbg1TiWUY/3qGIy2nzmZsIw9zy6WvitCNtF6Pz6q
         vV2QfVPjTaG67UTibkS0/WMbFzqeFO4UPQ4+ies1oUPCK9IYq6Sqgb8gbphyDxUgp1dQ
         efsw==
X-Forwarded-Encrypted: i=1; AL+hErEuFoqvTTTWyccxo5RcWRqJ2QJsw6lsF0XQAoj+b7BCYapV4Ha3PR/3mmyLE+5HOtxSNQzwSHpJHhDtkEMJgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+iu+2W41y43untMly4bJ0mUNXuiY7kToDPzZQxvgoJFAidRFE
	AWqkW5wKlENuIFx5zzOZAyMJWYQtnbmvhe4kRgZk+szbGE/nlPe136DYmu6otzr6lkn90g12k8N
	rOsnXhCHhNTCAsQcmX55AFN6Ggbanqi8=
X-Gm-Gg: AZFdTZdS3YP1JokHBRYsI1ZzXLF5E8OnZG9lyzgCZT1NIaJqKZVeFvUUAMUlOE709MJ
	0Y1UNsYQWxSBjtaooWPVKL00cJ80U71uOJmjEY91XoT/1G0hSU3FhggC6nI67juRDwd85FrKKgz
	Adg1jQeMVz3BDTVuLw/L+i9VU4vbrkF12BMBVjoE6whJuahPcC+lMUuStdeGRhfUUzyB7HgNV6z
	HJaBnQ5SpagzRXaKkTyIvS3Io8i+IQMub/JyAehYU+HzJBN9h1FW4u2j3OWZvXEKmlp6CnwQAXW
	5bybZFs71XlKEuFHoHL1LNqtjM7sUttyvmIFPBzefpwxVrzT5oXYS972Zo2VSM+odsKpZ8Br0Ar
	Gr9ZyGknxXtCb2a7MDLpBXuDHTSVCgJjQ+0yMpfboZGSJDBXgYckPH9ByPSffCgd6fAbTAjklem
	SW4cl3EhvW7Mx7wx+Z1dcRNbcasVolJ9ENcG+p/VENM+XfjgVSrAALmVTLMIbcUFsflxPFN6xE3
	TbOiHYzb1N5OSX78nO5RAGbcDV+SpszBNQdmKXwE44UfYBuBEue1PiuP7xgFR/2mnI1cSDKLFwL
	BqMIMpnnVjP7C7cOww==
X-Received: by 2002:a2e:680f:0:b0:3af:ed23:fb2 with SMTP id
 38308e7fff4ca-3b9c39345d6mr9328361fa.0.1797438901822; Wed, 16 Dec 2026
 08:35:01 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216160537.12916-1-ayush25khanna@gmail.com>
In-Reply-To: <20261216160537.12916-1-ayush25khanna@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 17:34:50 +0100
X-Gm-Features: Aa3M54qztovDj8emQRtZU79QyvprVZ-VXAEpIzOvaHwqbdY7n7GFD-k7b4D-aRA
Message-ID: <CANiq72=iaY+oD5thB9mOJ5EGvDOE=xwvGKRBOACm7S48dHs-CA@mail.gmail.com>
Subject: Re: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
To: Aayush Khanna <ayush25khanna@gmail.com>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	linux-pwm@vger.kernel.org, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, linux-riscv@lists.infradead.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:05=E2=80=AFPM Aayush Khanna <ayush25khanna@gmail.=
com> wrote:
>
> Hi, this is my first kernel patch. I'd appreciate any feedback.
>
> Checks: checkpatch.pl and rustfmt passed. A standalone Rust check
> confirmed that the two format strings add exactly one trailing newline
> without changing the rest of the message. No kernel build or hardware
> run.

Thanks for the patch!

Even if a code change is trivial, please do build your patch before
submitting it -- that is part of the value of a patch submission! :)

  https://rust-for-linux.com/contributing#submit-checklist-addendum

Cheers,
Miguel
