Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836556;
	b=NbQ6sqitSGVXp2pMbroPk4jz0YOBBQ4Z38dkDeuv9E8ePxizylPrnrzBqdhU36n4t2IQ
	 SmgIus8f6V4jEMu6Fmu34X8wukbXTFpWCaKWp9PI5lu76BlLMdlzAKb3geX+MRgMRLlKA
	 r7TI0Ogp9p+NxB+hjf3VvJgQCBGjZ0m3D/QlbbOmCCrmUy7Egt/l/kp3GolhvazpP237V
	 oXhnFhqIklH4IAmVgW0RmJZBA87iBnngkZhiU66ced/2A8MzqOVPJ8jXP1eq9p85EU0qC
	 EiU2EDlDP4Dc5l54Q1BKRtshcDWAw+lKHWU9G9pTKwYuTF5QQBrEMOHzOpXih733vSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
	b=3GEiMKssrDy3ukic88w+vKuBzjSqATcehlosrINplwxqymvJdCNxlIwfziUXKo+7oFPY
	 BWs67nrbKXaPzRdehIBd0yHt0UIv+wZ9pKDRnO0ix/Oeu7rrHlYn8ktBclweSjGlA+b1O
	 e3uUym8qJSvVKFh/ReqjGwC3QGrVoLJWb9sZQN4sJTZCAXOPLu1fQuGK7aYf0FzZrKLA8
	 27zMpbIqyMU9M2JkzCxCzvRRirahsL+1QbqCDIj0GC8n2NkpOXHNeitkm5KfvtmkIUKxd
	 gc95ligjhmnmpDSJhGaiadhWlEhI5pk15Ct2Xeg2zjm1K6viH4/e49SFwlocFlFa5OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=eoaA1inS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6EA606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 17:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=eoaA1inS
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9217fbf97fbso11779746d6.2
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 09:15:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836555; cv=none;
        d=google.com; s=arc-20260327;
        b=NhBnYkiUHJbx4YOXhvABL4141NE5k1enms+2WN8pPZaiSoNXNhLfxoFW6Dn9qH2iqw
         pFevys73/gdS4hV7ThFj1Q1MaE1GVhdyyyXoeXf19eeu0ADHihoWaGHQdSHMtHTcPN80
         X3tKcXdxRpUKPCZwwpaX2UBNLpw5qU1Ip0urygTMIV5HBKY7BKRQzkmwsAMhQfmNNLXb
         MrUtD04u4hgGAcFNzDF6r8JpwSSJQ4yh6ZrAMAl7XXLt0sA5lG3TVtg73Uld4Vf4pGBa
         4Ypfpc3n28PMVBZLmBN3h+4lKoUTM50f2Iltb5C49uL3zBqiJDkseLoCcLRySd0d8r+1
         WN+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
        fh=WfEYVMhwsaCHh8n1kB+I7ywDjTelxW5Hys0A4IrvPNQ=;
        b=SF0mDIFz9YaiH5YkT+Z7Sffy465J5fQcSziVVhQS+1pKzjbxCIBlY/esxIPw7SSRKQ
         F7FmzYAyvuOtPrxzwE9RQNRKhQ7r1R7tqENlwiX5r/zF3TbuLjRVIH5utKKxjgDzrsZO
         bedqaJ3suZnFHYld+2mwOfvG5AYVptg6UjBOW3AwwJK9FoxTxxRvLLqAJdhIRvrjfQQP
         5sWyomtAMmuqiCdgltqOmDVFultiZh7dWsKntd6IQD8mQ1F6hvHrd2Yyp6FXTKFoOtqy
         NlxvqnXb7+V5p/2PnrGiNfDoW4umy5Zjuq+BYhRZv2z3GyZEVSbQm99c4kITri/xNkxE
         qYAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796836555; x=1797441355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
        b=eoaA1inS+jcM3ZQFdEwO3P4fL7gHFvnndMfZ5bgYN+EfsgWB3o6JDbcSBSAmsKgnDI
         MPAenQnHuek+icM5H4uf+5Ea9WI+hQSgIKgSljXAmBOPvk0BVOM8JhEgFhTWnOZXNXz8
         bYoTH97ne8vT13FgrF4vq29MKTWGU4GVgWNiwBLbb4JTskxeM6CNdrpWdW/XRZg7sAzi
         V810tvmLnoGwUkHR+YuWU02+3DVeO3C6pnC4YvO4knQiJC5lk/ieuQjZ2U7EHhJOQ6I7
         2QaSh3omduSEMdj/b1e/47oVc7ZY7ZsQECe6ITDaGSIymTtM4RvbzlzzCfRNIvVrV3YN
         vWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836555; x=1797441355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
        b=GlB3ER8piGWtbdqlNKb4UeAvzViqpCobJrT8pRg8kIMxvvldbc5T5iQajt53sTV5JZ
         OW8VBcdW4tlTKKZwRQqxShxTAdXTg/QWkXDve9inzjWGGJGfLhGoKT797/PaNPJz4rTM
         MLuIpBuyo1XNr5Wn++Pk81PHDi89qulCSDjbOduhoYzhaJgZzJM1tmI7Z00ZJkgk70ud
         6ClBZKJH4Y+LqWToDc9K5facn/CHBsZwWW4aHM58MTzw0WYgewKw0PS8BM1xWj50NqEt
         4+MPGVemcDunNnNroipM9d/PF5MhPRn+MLicbHYzBPzKLm2cKaj+oycGirRYnb3IRPA0
         UyEQ==
X-Forwarded-Encrypted: i=1; AL+hErHZJDHem/OF7DZNxp7Ktt49oRtN3cS1g465Klwk4+tJtN56N+fUl+6aSFwLwduDkVoOSGGkTRNPA7u9qwsmvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwLv6ryHs68ZdsQLhtO/pt2Aqlqiw2a70kow3c6LZ+ykxIk19L
	uNCNVwhLxY9agsgsiTa3OkRnlkiqAnXushoJZsxA9XfPvp7L7tW8eJvh+fvtXtOUdrERtmWrwto
	nUP50mv8waCsZT9ezTvxR7rGyoqgJhQ7kH6ZSGMdX+g==
X-Gm-Gg: AZFdTZdnYFJRDFe3jSamBlLsTXP7yODfgFhTyELKS1P2J6FxwDv7OkSEQjSvNf7NUMH
	leQbBhkGUgLnjT1K1uKYjHEgQBLi10lpxChF6VNrPhvzebJaQXu7usoHfEvmDZ9qwWKgPtIYkik
	dINjSBexT0Y1GWiwcCuWYLMdzhclwoL5eSHBdPR/caLVYRVPJ1MHOtJgPM+0t0p/MdMmrTl749q
	deGMeNVbZevOgaBQo33wCyW0oKy/x3bbUWazy7AfKaNrwshPFdtj73De0c1kn6wpF8V118FYHV8
	hfuPZ8XP3sLuAtRftNIe2j4gsL585QMiE7cpRYIOr7J1sVpo5+kkLyrsjWIPXMGxRmYHdhiYymv
	Kc/Ar0FQ1fq0klr5eQluInaRZ+Ov7M4erJQW/v8pxxHRwXyXU3phOu3cIOTeH7RGa30X7
X-Received: by 2002:a05:6214:29cd:b0:923:c21d:20a2 with SMTP id
 6a1803df08f44-923c36ca322mr48388976d6.35.1796836554971; Wed, 09 Dec 2026
 09:15:54 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208233328.213037-1-pgovind2@uci.edu> <20261208233328.213037-2-pgovind2@uci.edu>
 <eb39f7ce-938e-481c-b9d7-c42644242b5a@oss.qualcomm.com>
In-Reply-To: <eb39f7ce-938e-481c-b9d7-c42644242b5a@oss.qualcomm.com>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Wed, 9 Dec 2026 09:15:44 -0800
X-Gm-Features: Aa3M54pCKmSNxI94MMNpGiBrWawEwMojpAfdyHCrGKW6MqHL-kB2lbYvWdAKon8
Message-ID: <CAPPBnEY-T7+QbZsYTOOML-9=3yWwmLBT2_tg_aC7ovYW48rR5w@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, 
	sboyd@kernel.org, linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Tue, Dec 8, 2026 at 8:28=E2=80=AFPM Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:
> mask.copy(policy.cpus()) copies mask into policy->cpus, just like
> cpumask_copy(policy->cpus, priv->cpus) in cpufreq-dt.c.
> Is there a reason to remove this copy?

My mistake, I thought it was unnecessary. I can revert that change.

Best regards,
Priya
