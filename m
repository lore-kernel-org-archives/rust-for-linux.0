Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796891180;
	b=h+KuAGcjU+04QUqYOWgGx/eAVmvog2prHkcaEx8WyA9UUQWyyDQS8Mviz8/xB4ZOeUuU
	 3Of0QBnF8VOQzPKGof9loOSl7qJ5CPUtx52CeV9JBWq2uSwIX2avzwifemAluBq1hYP6q
	 CAhS0izfhNmId80BIn5VGoC8qxMGepCwux0D6VN6pcp413i9azrRQjtAjW6IKGZE7vtfI
	 VdN5JosuruBPZ1f7tEcJ8uhWvTFVf44Xivb8S6Oh9NmdLj//YqJ6pG7rIWTb+mu3N7Dsf
	 RyrOU6mBFC1V/m/zLGVeidZxQv7rA0e0jpTjHoFMm69sNtHIdC2bvTK9ZDp7GacAcUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kE2jzz8k3BT2sldOdK6AVwPVRvbwF7+9+3lEa0KIbsw=;
	b=JCJRS/ydfKXEQaUZFGNhtVJI0+K4VATteWUz1YA/LvDt7Vx+82iFkWecLfYMdZ5ow3PD
	 58ynXngzjNLD40nL2SRr8A1BEt4HGC1DH6yAnSTpfmOd+unbYbxKxSeaBf4NbLazrne4S
	 7PUmGKT3mkDff84F1zu0yOZxPvFMgpyf9s1hFoh6CiD+jBXeBEx/Ahj/7cUbJD2haz1wv
	 croZYTDU/pNRfSpC9rk7//icF/Fgf+hoTz6WH4MXRTFhlrhaaLHuxjy2DF1m1a8fo9lif
	 4SPRxj01nUqVRnyJLJt4ZFJd3m+0VJZjkbPiGPwoXBZ6fbxFyN+BjcjDzRQWkA5LSrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOb+AZMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B24606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 08:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOb+AZMh
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so2544311fa.3
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 00:26:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796891178; cv=none;
        d=google.com; s=arc-20260327;
        b=HZFi4Ztg1qaDuePz2MdzPJ34XVqM8fyP2IbsTHO+nde8/r+nugLoikQpKA4sHR4Lh2
         vsYZwymaBkMBt+4NpjaWESUoxntr8ZvESxOMHxMXTW6SdY3m4g+x1JX8eXFi/J7prJOm
         i2UGT8V80MQFtKt5LP8yU6JF/EYvQZZJ23aKlZouTZBP9cTbiY2/ngSKqCdPsFchYUTW
         0nzO8Hcmtdr//l73FeY9HeEoQVjvgG5jKzmFZbReNKJkMUUjOaD8VvDrlMKR060JLNDA
         u36yywLX6hdWGl9lM+Q1WlGSlaDmtqoxhteVEE0rd/Efv2R/7g7vlx9MBTu/wcaSwiFm
         Gmzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kE2jzz8k3BT2sldOdK6AVwPVRvbwF7+9+3lEa0KIbsw=;
        fh=g+83exZyKyjewPDsoba3D0KApA1LJagyIeGSYBsumyg=;
        b=pQ9ts+mYYRa1mn5V3jm+sTdCPjoNrziEyl6E21gXoM/T04AojzF0c6ZUcM5HkkYT4O
         EnSFKLiF79n0kALc5Anyqx9OItgmCZ999AoObWZnFV4r3S7itqKw+11LiBm1Qc+xGV/n
         sj9J2U1gY39riXN9L3ZT+Boqtncwr9d8dSaDtv795d9UZ27poXDnr3rnYZFJUPceqz9y
         M3MwpKeKHeWgmO832YbhYUtHywlEot0bkUaOGcJmkjEvNCrcWLDzYY/yVpsX8fPiKGtx
         6o2ZPTCuBn7UuOZ0cOEpebly0Lpkkn5UpXuJcRRA0WNHJIzRIHf8Hrr1SaZ/vMqTsLPE
         1MVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891178; x=1797495978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kE2jzz8k3BT2sldOdK6AVwPVRvbwF7+9+3lEa0KIbsw=;
        b=SOb+AZMhwt03CZgd4iRyfs4LZEGS9MNMwS5G4u2w12Euc62UwAFSla2vEBKI1plDxd
         hH2aRIHk4zFL5dpvzS2qRAZxn7BR1/FVqzrIXOkjUcNyIYwB1SvG6T1QOfDnLaMTDghz
         zmu3i9y/KLh4Rj7sbaOdUaHJhn26yFAT04gTz1UFcJcBB5XvC5y8lDY2OhZ1l6GW8o5s
         HgpYz12VOu3WQ9+WA4O1BUsYP79+5jxwVmNybJI5xaTTGEzU16QQ/nHD5k8yheEMPfei
         Kn/7zOFZkvIfA9lHcyDsY4IiD/fRj2LM4M+fnwEX1YLidQNYWztvcmxcaoEFwDgoS2E5
         tGoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891178; x=1797495978;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kE2jzz8k3BT2sldOdK6AVwPVRvbwF7+9+3lEa0KIbsw=;
        b=kDbla80HIQrt4FawalSYMq/80LEvHz9ROxXjcR9U0tiVEKlBLmCIkq44hL/T7F0+Ea
         F996+1OAzVJvLyViB1jfAr93dAR9fl3bdUnDqti+UWAO1aoVMu1mLX/RzDhh06JbZlpe
         RRFwH1KuyoGya/uwThw4d+DQg0DoEJhLSxq2jnWDjrnwejyWHkEL/oU3kJZ0o3qVgUqW
         Iid9DBAMf2RVSlSROgOtKvL6hG2hn/ZaJWPhp/QbGjfo+T4TP5Hz5ltzRcKVCcGl/eS6
         thW3XZ+QpdoKifVwT5cGBuMOibnzXeA/iYf34RiLTMoIdv0WV1ZANv8Lq0YTd4W2Q1IX
         Emrg==
X-Forwarded-Encrypted: i=1; AL+hErGtkwI8/UoFmOeHkVsHzbURJxfUlhtio5rSJdFILfuoNX3hn3T7MPzd+DDSoJK7unMDc0xqKrtXSR4h0rfHqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFEy8D5BdgKNSI/xhZLb7N66494Z7ugfLF/3d2lahr2TYbl1iJ
	yAWSCm9sNG00YAwsvuPehmG0Td+uoyT/tiKK2npcHJq8FOlqaVw6ZdgUWFbkaL4Wys5wRoODovn
	DehjLepveTsJhJ7D0YLT4sUt/fgNP9aA=
X-Gm-Gg: AZFdTZdtHKygDA/JvkkyjbKtQOL/sPMAqws2lx8YdyMvfUZLUVL0k+jmXpuk4qv/Kp3
	48RLrVFBJvFC3a2wTXO8g1cYtShsHmNwihzLf2Z9PeSMjiE9xohaT1eHhvs6CNs+ohj8D8xZsyN
	Z55tSlCZG3gUcmJPoSkYwRtmPKDck+ukoFOEZ+TLvXXxWRnUmcOjtnvicQZP8WbQWuFfEUkOIH6
	h7GprP62AITjk5UekvVTiD3M00EH3Ww2mErM2vwOgUn7N8UvQQDPUENtVCkwMr4v1wU1wPWgKSo
	fiExHoLEeTJhrw+RSz9ZjuGic24CY3FOr8CH9vUlCAMgyYjq48+3lfotV50e/binkFwvZ6LgeZ9
	TZvKaU8iibyjNVVZczc/SlU+3hmLMBaTq+PLEfC7fIHVVn5tKWiVfvpqtg0lrvk+wSbOMyun2rY
	0ZhNZnNxBkqdKrtsyqKBiqYUEoJaO/5cLkEZgoXAxcQd5cThwHlq/i4hNperC+n2ZY5ToeArqlR
	lfLvRzcapAhM0fT2rzRgkSYrC9cSM3LB2AULgsTkq/kadgIyPP0ZHtT6fqx1BeQoBRP0DScXw==
X-Received: by 2002:a05:6512:401a:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c3b84c383cmr1279488e87.2.1796891178438; Thu, 10 Dec 2026
 00:26:18 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208221032.3473486-1-tomo@flapping.org> <CANiq72nwo02QVMeMHzivE+GqUbLrWrw0mUSY22qV4U_-4aUkRQ@mail.gmail.com>
 <DNG9U99Y8UTC.1OMHG1YBLQDMH@garyguo.net> <20261210.083157.1122059051737850989.tomo@flapping.org>
In-Reply-To: <20261210.083157.1122059051737850989.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 09:26:07 +0100
X-Gm-Features: Aa3M54odsLIGcUwvDbeBVl8MOoyqwl9XefU_NWpRcNzvqLSJjN6hbOus824Cj-8
Message-ID: <CANiq72=O7R5hROXebhuVL2njEVD2YjJj5s1AFdkcT4qiMmQCwA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: gary@garyguo.net, aliceryhl@google.com, ojeda@kernel.org, 
	a.hindborg@kernel.org, acourbot@nvidia.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	fujita.tomonori@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:32=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> I tried it. cold_path() does not stop the unrolling in my setup
> (LLVM 20).

Same.

> Right, C has the same issue, and unlikely() does not prevent the
> unrolling in my setup either.

Yeah, it is definitely not urgent, i.e. we can try to think of a
better solution, or just leave it as-is.

Thanks for looking at it!

Cheers,
Miguel
