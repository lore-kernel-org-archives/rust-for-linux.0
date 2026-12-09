Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835658;
	b=GiV6U0VzAaEzTqn6uSETE9r9Uina8V4wUR3hK3eHB5ErXSwKrQye6QcKpe0BfVTB/2ez
	 BzdWn3xnL+TmCIl5TNyNcVRWwE99Le63KT+tfrglzjDM0O3auNkLAaqbGFeR+CM4xQSlk
	 Bi7hK6gvSUx9Iv+foLgfppzh1uOzIQ/NuY+98u8P/EKu8CyYugB8Ierm18cUic5QkC8Jj
	 2usUbH1PBZT9s3eKbrkDi98yWrcc6DhuVRrMAtHsYKlTbbDHA+d/1izgnY50S5Lez0ZuT
	 Dr6DOPWSYUhzXAvgBTlHTkbF68F9mgW2sZXE7y0recMwxln/Ew7K1bFxHX/K86aTENg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YnPqpOOXr38wS9ZhgnbUs+7B6fApGifidw1OIYetyX4=;
	b=MV+onslvPkajPlhB5G9Q88yPqu///pHUER3UxuYBhe3O1VW7DIcItZsu/9XrkvtBzfZL
	 ItxFhJTc7JWEMcPU2fb4ZHcTRD1hvw2y5i5cFTmL4rO+C4/N8Qmn8XMW55opHF4Jt2CbK
	 9T8v9Ny7PDaR0Hbk0MeXEelZhJ0R8N0jgCUzRnZd/ebsZ5wmwzfmfXPt+Q7mxczrNmOpa
	 eJn3BF6Fg+XFzu/6a9gR7ubMezdVim0P2ogDHyxSwRMZH5C5I7wQkRsTPfnadu9s1ZqBj
	 vG/NTsRDla0OhfVKTsWNj+7QeyH/NjgGKn6FiiiDtQaZl/Sdef17N/RFOL2Y3R+T8hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJeQuoyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEA2606A33F
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 17:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEA2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJeQuoyd
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c335ff4666so64086e87.2
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 09:00:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835656; cv=none;
        d=google.com; s=arc-20260327;
        b=LD7BR0VRdvP2KPmPTft34IqENuvT/ICkXfGE1kPsXtufDM4eUkkCTFSMlKkhD+bo9l
         XP05tkYqyMWN4z8/Z/sSLlGnDL+97ibPz/UBMQFr68SSDJHxifo4EJW2n7KMvAi5qi/+
         rmuFm3i6fJtVYay+Rkfe47QIQjbl+/PT7UubaHWHZcbtZFG7qahfAnSEzkR183CIAMqK
         hDrCHcbg4VKNa3biNnT8AnudaCT4vNe87Xdm3EVyEBIKWcuithfSOtn+1PKXkoacpcJs
         bxPWetbz1Z54PrlBu0mzGP3sWVtgU1mdLHQnvUAjXe2HhwFq+BdE9u9RRGAF7gZxWRT6
         /Dgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YnPqpOOXr38wS9ZhgnbUs+7B6fApGifidw1OIYetyX4=;
        fh=odaTVNNg/x6QVqrlMk8FFaWp2Ah1oNwR8llcr/Fk0Ss=;
        b=CI8D86FzPAdkGsEljaAWqcnmJhEAjCqK98a3FoE6LsIVeHKHPOK1nEk/4CA5myGnVO
         vs1PSjmf7RMTGxNEB4uvMPZvL1b9zmy6FAY29UWQrvzxlAbamrJKF2jEa7gLVWTiS8cD
         NwI6h7nMxQyFD0oYOhmdqqrhlkQy7XzJK5HFSs0uJND+A5Zx1QbXBqCnLoB2fbbeJPoi
         GDsgQzo8uJR7pkgKuRElEUVSRy2AfYGTqqPxgODAExaZW9duy0jmUjCQA34h0EeZFS88
         1dh2EH5b/WC0Y4AlKwdQc/DaXyAaHtr+FQP6fodsPLC9AvBdNdgWgJrUJ2JPdhlV7oKn
         cxTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835656; x=1797440456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YnPqpOOXr38wS9ZhgnbUs+7B6fApGifidw1OIYetyX4=;
        b=PJeQuoyd+psF9gPNjj5ypfVXBwv3Zo/0Fx7h7n82awkQBiVwfk2RkFHh/kP3dHJzig
         jd8MmkB0QMJ6rl8nnrY4KP3aX7h9ZjCUXBctDleyEFwRfaSLdExk8pTONb5k8VGVQ13i
         2oc9n+536tM3VskZOcv6CO2GoiSfUSni8v57MexMkYW3sR7kbd4rT+liax0NqGah4In9
         8y+vkbyZHDUux9EE8W5nXGzq/LVUpqGNzDPIH6q7TqmoP0Dcw8hC5J6z5KlJU5PNURJf
         NB1mEObg3EV6ONRwvP6ioj203ddb9OILKfzvwcOFN4vD5oaYWdfKPgMZeZYW3+ZbQMVE
         fonw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835656; x=1797440456;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnPqpOOXr38wS9ZhgnbUs+7B6fApGifidw1OIYetyX4=;
        b=tIbGVk9ag3wqGVjo9/d/1UtrM35fwewYuCGyQ4Ku2qvPcJ29SmbeOQFXx6X8XUTY30
         JTfpP4sPQL4FFTBYnoQb1UkZnJMMGaR/fZOB/V2oNTVPosIWAR+MqlomFmavVXy/GY20
         jfEO/JWkYUDyarsr5Upxk3qjIAIsd7AcPvsB+6k8N6g9SNYcK+K18+AY6YmmZjwB+kb1
         hSir3h3a4G8TllGVcvNneG1Chln8JCPOGwof0dPTJuj7T53/WC/tAGBcvBF+7ic6X+e9
         SF/huzC6TGurWElEk7JPtER0/GnRfoULrCEn6xQHEiAuLIOL1R9tVZvV81/JnbMmAGR9
         +f4A==
X-Forwarded-Encrypted: i=1; AL+hErFDJIOn+7/yiVHXWJJVLawLZFu7jTyYv+tNnzNsz89XKr5cniZlKYUDAKyUITVa67co3zdH5bGcMRDsHpbHDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfSPbJuW+0f7xJSnbIBywulHNk2wYsMJUE3OrMpTDODZqoB9RI
	7lWUtmdqmg0aXn24m8E6e8M23zjGHvpP/O2kQOGzYq/gQRZdFWwv2XzFA9J8WSeBVylvWQMvPhk
	/J0PdoQCH2CspiCzJO2DcsdItCwyVKDo=
X-Gm-Gg: AZFdTZdOKezXecDOmu0FCpbjmDDm2+N85E1pxQyCqZ0rlSDqX4gJyR9xKILg4x39+iT
	pmrFPkoWQ1eEsH59XELhoXLWi3lqIIBvhOjocWINFEeCOh8HaOixR15WfBzl7jxwmSheqHm+gOb
	P5tMQ9OmJ6GeC+aliPRzify4rBvc3WhwaucpEpum/qNIrl22LfoPFi7VaKBfAgW1L7tZ+C0rwZj
	CxYaOgEj63J44qMJc+7JR71PkXMloaLEl82mSqYN7ZdcGW8YEc0ktshvmadMsA4A2K5dNHwWR7p
	bDR5Q9clNcPtxttWx7WW0bVwJcz9y4VS9wYm5vMlt0u1EP7P93lCHDYrpdTSkPfDCyzgItIhSFt
	gb56xTpGgzsHY6vZUGo4JXFdL1k8Yzge3wUgC3UJx/H+4hPBrKgEVwPiMP3kA4cHcpOcas8+mof
	H6IUNNwNYKxyNDdPzs5n9njN+4jhidCvKH71iKXIRgfEGo8Of7aIqM5bAv5hkZMMHiEplADrKvq
	06paf1kbyG3reW257GRPvwYVhitZ75SpASctvnALA0ZkOPUj76dO607u2ENoOhV2a50Gr8K
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr667265e87.6.1796835656160; Wed, 09 Dec 2026
 09:00:56 -0800 (PST)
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
 <DNG9OMCFOBKC.1FQKCM18H2WTF@garyguo.net>
In-Reply-To: <DNG9OMCFOBKC.1FQKCM18H2WTF@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 18:00:41 +0100
X-Gm-Features: Aa3M54plpb_CrOmI4v-J8dD3vAbdVLHem6FnBSUfqvTHr2sRKZu75b6_6688Uuo
Message-ID: <CANiq72=2VXwTC0SvkLP+fifBS5BgBU3TrVguLfw9EeMWqLJcSA@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 3:21=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Do we need to actually do this? I think we can leave this crate out from
> documenation.

Hmm... It isn't strictly needed because most people may not care about
it. On the other hand, I would expect every crate to be there, even if
it may not export anything (and we get the checking for those docs).

But if we don't render this one, should we render `compiler_builtins`?

Cheers,
Miguel
