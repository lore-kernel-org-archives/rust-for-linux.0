Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798578331;
	b=RBKzKv9GiBbFlILxktYKdHJtGkoXCX6k9w62WAUgA/OdPSmOA8XJj++HOak9Y5i7SBLX
	 o5M08qILCOifEpVmTCL+4CSCy6uy9/dWoh8quaka/xyL3KjZwT/ovGArD429Gz/n8RayV
	 0OvZlmlh3imBuJsPAP+WPBcUxRadVzx4TQ9QHT8CmAgpjIVPEyzt/CW5/6gMKlQjjUTrn
	 AdkVfovpVhOF9pegqAwMp5Owl+Qa0C5HP5pby6LduV+/c/drjYIuCKgnwrra7UjpL60/r
	 cYsTixH7kmnfFRvcVjasz0rXfbO3+GnBFQD46uzlFcUMl8CV93KHE/IPaoxjdjv3qww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yzHlcXp8qcBgUQHrY6g/W0Ym0V61yppzJcQYNy6DdHs=;
	b=ShsF7y+zYzkKDbRtxt+L21SSIskn3wN8WlUdJOxwIYVIlWrObL1jV/psPfeqlsN1ehdV
	 iKhrABjxf1cYPoR0VYlKDiSzGMhGtPFjp7ZBuw9abw/ojqRl9okx5O6ASp4xAgIkXciEX
	 KRSWowjAINRLRNcv1YJxTPRWPFDFZaQ+wnLYcvTFxSVsumf8/abPu4jEdQPxZjhQGDhIk
	 VvcYCRsoyTq8zRK9iEcU4L1F3uMaSGQJ1kjrDWDmdsQe+dBWUWWM36JOZn3JQYNP4P90A
	 w+X92BB1F5XRYkYofc4Y4hHKPW5Oh/d+k+SKm9X0N0hoZ3t9T1s2/q0tBqTyjpI+eLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGQVcDsP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81771606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 21:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81771606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGQVcDsP
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c432e55a40so5389101fa.3
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 13:05:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798578330; cv=none;
        d=google.com; s=arc-20260327;
        b=oFB0WYfqBd5N8NnGm6Vynb+SfJqPfrkTFVKGssWW+RC8DsXhLjRlTPJVJzgeqQ+7JO
         z2nz3W2l7iExOkQOJrftv6L89LD7lgOVgid3eohfEyoP4SIpWVpMVNkrlAUQbXVoJTAX
         khOLaFsAC7C53YNMms5JbVe9iWJIHReD1FglB+L6/RssT9e9g9Tb1fbDJ+CNpnKnNvr9
         IFzBDW9cI3O8C/cXi06JGSr3qQTR/lJvSGEKQSPeAEYJZ1Mh7lYwcZLjcYYbs1YcTp5/
         lsCThGY+72dxJ+3UXUsMKxef2BjXjtU8oxSnU/iWiIAVf6nBzET+7S+P/v7ZlpOKa4rR
         Mi9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yzHlcXp8qcBgUQHrY6g/W0Ym0V61yppzJcQYNy6DdHs=;
        fh=p6Kx1guHKTrwfppexPWU9r7xg5B9vjexijryhQOmgkI=;
        b=P3i6g8jvJJuWtIIxPzmtF/VbMT6s3BDAEoEm4X19OyeEMeEYpMn1D+8O0BccUv4tXa
         TTM4OKBI+b5J/Hd2w7Vk01YbX1UC5LAyByPO1Dvc3WNmegX2ORKXTZh7qw0J2Js3gmAd
         GnnaN5kfp7iB3QK14sAewxlqbcq6lJHFTNArZnyc6GJQQB2iM8Hlj5vbm1FWUbN3+tMr
         eBQx8P0ZAsehtEYoLdMewoiPVawmrbNdDPq+Aoc2VFL0WN6qZoeUANLcSFX50EYlHB/v
         0SIdR0TMSl2/negGE834I50ts33Wn9HGUKJAVmeyj3LnD+2V7LqtrUNFy3bbRIkF2NnU
         F52A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578330; x=1799183130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yzHlcXp8qcBgUQHrY6g/W0Ym0V61yppzJcQYNy6DdHs=;
        b=vGQVcDsPWEXPIaFgZmlHRUmxzq73GuteI/0qGVvReV58FnmC0IiOj9pr3zPrUJHfY7
         amdAhZGPOu0ANCiPFcdJxeac6ci0P63WrERe/gUtEGlZ+3hV6DTGJ5WoFuiKg9LWBshq
         pgTj7FXSDzcrUd1lOURu/Fns+k/ZguW8plBZkWi0ovxDXi7qmisnSgdom1gaAkGdqxZF
         8V2kYnRsV3Fv4TEqRNB3QJDvDSXUBhopyNmwlVbDANtkwFEXRujuSdfA3SLyNc8nSOHt
         y4zaTjqpJYtGfqsGfAFyb1x9jCcDLd/7ZwwzHqUHSrF4GMJJOZ9bgH7EmcgK/UyT02Rn
         8/cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578330; x=1799183130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzHlcXp8qcBgUQHrY6g/W0Ym0V61yppzJcQYNy6DdHs=;
        b=pZzsBOTlKNimupJ7pvci1gpDEFg1h+KiRnkTDE53KzHbBIzfGxeqURINAL+vCaKgIO
         nKMz0UXbOV/38FN/21Gk+W+NLxkMQnyZGpnZd/4n5KjlW94Xpiupru6gGwGr+YufZf6G
         ayPYbwcXgpVpUwAF9f5SHlO59G8CJebVbFcHL4PVwBIDykKcGTkVHmC00NAwPZzLYVf+
         9ozh/hE0nSh9evhAt//puxewU2RspkH4cRG9cOSiIxhVLPNStcPT9NktP9atnQOVHeD1
         +apr9PgXn7mVsGDi/PuRnSMAoUBdDo6B0XATWu5Mx2gwWxYh+XYQXuOuhQ0YE5Hu5CNP
         S3hA==
X-Forwarded-Encrypted: i=1; AL+hErFljO1krs1Av2QkFyCsSl+CwEVcTj+LYuu60HPNATETeCZz/2Lt8akdJi2p9htDA4tG6lxPgE+w8RCEs+b42w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHW15Pbybv3RNAmIhq/ph41WxS/re4pjl+68oQvQ5I5ckLG/DsY
	s5LQmr+2MPz7RSCLwOfuwmtvA59urGICxa8YReTz31MX9lTFjsa/U6+2FQXCNMRp31qPAQGM7+l
	Ec/5i/l7GzBJzsoMd5PcI+MsP87Duemo=
X-Gm-Gg: AZFdTZcHwEkUzKQFEQVFK+DK+0sj/Tjot89wKBivtCdc1DFzf4Yc2rEkECO8bY4p29l
	iv+AL2D+1Q1ONZbASxURBnYDIo6fDXkkXpdKPHDQyC1bk1oFX7TqYSESPNxqpIuuVY7rkuOfVcU
	PxVpG99kht9CwFiioItvkAsB9SY8shfHcQrh0tAHil5W0J+ShJMSKis1qh31dcPmw21s8R5gUgV
	DkTRP6OJco8cXDbzfGL0UdRQxhEQXWTYdLtq2HFQuCtFx4KMWSIRH3594D9tsOQmnhSFquf1cOF
	iFqacbK+VqTev0mXcOOF8C2opt0yg0VVql2e/8NLW2HKb7i4tbnuue05QHvNBW493peI8YTkzsg
	ek5yFlqib4/3vSpUh3O6eC23y3/sHzY/kIJw/thmGR5sBw5KDo6OQ0GPEtTeYsHPVl+v8t3JEc3
	47VAs6U57Xkt0AqlhJeewngSkh4C10VQJ7Ol9df7U3z8wFWC/DMrrIRedSlVCiL4Bh4X14biDKT
	aiPtQRoOs/u5fSdDtCBjDH1HM8GuQoy3R13GUv/bhLeiPeMbJIp+WiXEK+kFVy70KsWCxxTZcRb
	m88CxDC2SpWglwEv
X-Received: by 2002:ac2:4ac1:0:b0:5c5:3fc7:56e6 with SMTP id
 2adb3069b0e04-5c5a3aec846mr4052911e87.1.1798578329395; Tue, 29 Dec 2026
 13:05:29 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229145825.327418-1-yusufsalihmamur@gmail.com>
In-Reply-To: <20261229145825.327418-1-yusufsalihmamur@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 29 Dec 2026 22:05:18 +0100
X-Gm-Features: Aa3M54q56ar1t7eCqXtqwpWnZdTrvPJSOTqrkBnA3CdTg0T_616D_PxyMxiZ_fY
Message-ID: <CANiq72m0oSpDFdiLeA1WMF+WeSaQWVwg3i0QiQRFPLMy1UWAfQ@mail.gmail.com>
Subject: Re: [PATCH] rust: mem: move `Alignment` from `ptr`
To: Yusuf Salih Mamur <yusufsalihmamur@gmail.com>
Cc: ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 3:58=E2=80=AFPM Yusuf Salih Mamur
<yusufsalihmamur@gmail.com> wrote:
>
> Rust moved its own Alignment from core::ptr to core::mem in 1.96, and the
> kernel type is a stand-in for that one, so it should live in the matching
> place.

Rust 1.102.0 is partially stabilizing it, and we can likely fill the
gaps easily, so I would just wait for that instead of doing a move
just for a few months.

In fact, the parts that got stabilized did not change significantly in
currently supported versions, so we could probably start using it
already without much issue.

Actually, I asked my LLM, and it allows us to remove about 140 net
lines. So I would say that if we want to do something today, we do
that cleanup directly. Hmm?

(Ideally, upstream would have changed the name of the gate for the
remaining methods, rather than the stabilized ones, but we can still
allow it conditionally.)

I updated our #2 issue with it, by the way.

Cheers,
Miguel
