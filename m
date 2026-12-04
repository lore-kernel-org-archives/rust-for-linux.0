Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372997;
	b=ILCuzqtP/Lq7CyKpepV1oDPcLYApdppQRgE6sfirVu8DRUTFhI8GVaxCN07pXPIW98BV
	 cFhLN2wRef100H66QcO0yyibYTc5LStz2g+Fx/H6OB6D65+pPbbhrQaIaxqfE29TP26wO
	 GNYKhhCANZmmkl4KUy+jgkPh8Q+/UnRTUbafCDbv+6rwUjDjx7FLp/jWLCPGpPAT7FptB
	 v356a5E2slR7TeqhOlrDj1QOC0Hh9hz9B48ZVC0VDRU8tDlRR6S03EP18FJAWSAjKA2Xo
	 PJv9ijwf7P1LEyw/bOJxrzlO3Pp2i28r88qbdK7dHsU3cmOw4zdVcDxlu5CZ0o49F8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
	b=R6KI8p7qqUUv7sKsCqR6sIGTUY5HvwPfKTxc6DA5vFYVozAJl8zeVqBIdps8bVDPp1HF
	 8qtxTUg/7sAwSl5fUQKyj4DabLPKHKIUQFEXGqDjyT+LehhE+XYTEjGUAAA/5ClMd0yII
	 55aOnBloLYl52Ik/iSmxiSSHwLZVelakktpu8tFp88gAcntV7vUqF3gEfmQzSbpmjIc6P
	 wyvsyZ2jAp0Y6JVzT1QxWBo71u9Q87so0ShY3VZTkC6b7zkV18f0Wh+EjsNdGjmUuH6o2
	 MvmHvbB2O1+o22GiXXQl53OTOBHaAFstyfvoPdXmvZXDo3TkG8WNWtbE11vIRbYgLsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SJXTd8xH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C8606A32C
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 08:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SJXTd8xH
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so434032f8f.1
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 00:29:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372996; cv=none;
        d=google.com; s=arc-20260327;
        b=j6XlbqyJF68k7zq4f1TqnAk3B0cZyP0F8xp8352uikReld6d6VtUr4DWhcizO6yR66
         6BfT5PVqB+qzDOoQFZw/CL8qt30fiMOAvmYWUWxw4HPDyKSsEFrb8BTU4EsonqPTvrhr
         9bi8f17fwmazPsBkTBU5G4OW1Vmg/UONfBPfPeJRdUJBd6IgJIudYzOsJeRaAcqRqcUe
         mYKtj9efmhgRFmScp0vWqBIpzQvH0TVvdSClZ37+FYMHe5JPhOR8pZn4oMGBe6+GVUYn
         s5c1QPX3RxA0wCK+9d+wKg6OFz8BatLeKgVVlJRzCqCAhOcKRjCv1SuepvXxX7SYMFIJ
         pPug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        fh=Mt0tVshpLtfgnL2ITirGLrwdt54/JJEPXd/Jcbnwig4=;
        b=WNAhTRaPhRHdh0V4DLZwHrpx3rAef0c3EhT/HftWu8DKfnHeGci9Oo8fZl+DeoTG3m
         MWI2ozGA/Ot/Yj9HJcOSd7V3rVKJttEAfzuLO2z++BVjfmVm9PGXvJ3viT/HR7EdJS7i
         mYA9LNL0sTT5oTxWwIPzeutQ85qynnuNb5Q74nECAI285TucAN26HlbwUDVsddHfG8Ag
         /1yNINU4l2rQ0x0xdr4JJKfHrT6nujxQi9jm46ToFVrFGobQgMCCp1G2Jcgxvd0qkZum
         3x+mx6x5Qcv7p9pkgvWVS1QLlVOKLnroxlb5ajSPiPShxS+MaRrtcOxFW/EZ389B1/zW
         l2KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796372996; x=1796977796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        b=SJXTd8xHjmRtI7i+bG9xdF/y4MkvFfOb3iKgfX20oU8J5jUlzl4IFzGuRvXYd2kTdw
         XnSMosug8psLXq9HNy9atQKAkEZVs/rtzeX8G/okZDoCcoayIuvyYnvwg4Kd1tx8Vl4Q
         skXN655BZBSrqn8pfsHkex3hHzXf0Ybq1IARE7WB1LKeb7n8nACJfbJ42CP5R8zKug8S
         1STlYYnT3xp3APlji5QJ+XBnDI6PbmiCxbwoFh4m+97a0W3Ni9+e3+eHUu6IWbTmT0iH
         X2PeXWkeWElt9HfFZc2uSCFuzfxS+baRUfte12Obw/qZDMAZgPiSWdBSjTLh3PMIZqSy
         R9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372996; x=1796977796;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDztYbhwEHn5vPfqbWKsPXiRP/DWDblAfDOM4qBIJzY=;
        b=Xtgh8fEupnZoohtMSBblWntatY6R5ewqm3x9JVuYqbeK6U2D5f1HVpCyf8CP9ZTwrE
         5ak5h3pftqRd5p8WrWvheqZFjK/LFD3OA3UacdtjAtcBBfHsloILS900VyjrJCeteHwv
         MQ7s1hFfFksIMAWhP3G0DwJUdcbwWxF5w7tkxiqLVefPFEJ5TqL2cg3YX3rZ8hR0kvJN
         gSA1+fFJ4YnfXyM0j7gEH05vayGayMNbzZk+r4rT5JrUryEoe0VtfXfQIJBiUpoN2Cco
         5wljenvdlgEeSDJW/aUq/Qg8575q34z3kB4ta2SR0GBe+kVKLMMlsLkT3JHdeA2Cnlyy
         hc4Q==
X-Forwarded-Encrypted: i=1; AL+hErGBSaCOgcXSG2omeE2pwXnoXcTmum16ev7Hy6BWqcpNCHAqlDx6mHEU0WWamL3OiGRNC/wMngB9hGNDkL0fyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BdyFLuyVDWnkZfL4ZJMzjM0KyV1P7RxWtaGZehMjINI4n9H3T
	E7SaIjNwjDqMEqTMg5BTD4VLpJA/lKKQzF5/jFIfNUItmj5QkPC2EQLo3dBeV2TaDkqgJHjMcHZ
	tXPgmUtBB9Lo7M7juyYCt5dND5XK5R29jOTDNaoog
X-Gm-Gg: AZFdTZfGORNMgu97wM3pZ229Qmi+iW3fVzrjEe+mXFgP2EEpI1VDRF+sqK8vAJW4+tu
	29Y3iZdUbJgm0rVPk5RAlFy0lRQTgOCo+vtN5q689E5kyXiiJBaQK2ng8mZpp1YjXZ6/831tpVu
	P4DbEDJ8dQwGM4BSAL2nVyzje5K9Ddd9Y1NRDZQEOOJShj2WZQ0f76/SgWUzxHHEAkZ5S7kNB0e
	nrPHA+gkYthQ0X2IlUH+Yr+EsJNMfl39aB1HSHN0SyWYQcWMJv0JUDRV1B/yqL8MJaaJjusqBUQ
	qctZLlmGLCR6D8w+tFdmr3Epgw2rcovQ8dS1aU49CB1av+ANfjB1N6Kx3xYUfUZqohEe7iBKQvl
	X4XcbcLVrpbpdAWhA/pjdZl0r2vqEMSdGvb3Yt7Bpkm7UDsfnYrdMjpARKkZKuJnSrGiqn5LsmR
	BfSQSHMRwO8TaJ2JgBRYBR3883h7nkVdt4AEWRxj8LXAfn
X-Received: by 2002:a05:6000:460c:b0:48e:7470:9e98 with SMTP id
 ffacd0b85a97d-4d1e9b1fabamr2357141f8f.39.1796372995193; Fri, 04 Dec 2026
 00:29:55 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
 <20261117-tyr-remap-2mb-v1-2-2a8efd4c8180@google.com> <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>
 <axJqZlh1WdkVO-Ua@8bytes.org>
In-Reply-To: <axJqZlh1WdkVO-Ua@8bytes.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 09:29:41 +0100
X-Gm-Features: Aa3M54peI9wz7WQ8SL-_S4Tz5QzJBBkA5i_3cwcoU-WN5C4BZzWt2kJbV5_s2oc
Message-ID: <CAH5fLghurmUZSi85PKg8Jf3x+yjcMX+tiumrmxbm6tA3VYYRbw@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust: iommu: pgtable: add iova_to_phys
To: Joerg Roedel <joro@8bytes.org>
Cc: Will Deacon <will@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev, 
	Deborah Brouwer <deborah.brouwer@collabora.com>, Sami Tolvanen <samitolvanen@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:23=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wrote=
:
>
> Hi Alice,
>
> On Thu, Nov 19, 2026 at 05:23:22PM +0100, Alice Ryhl wrote:
> > Joerg, Will, any objections to merging this through drm-rust-next?
>
> No objections.
>
> Acked-by: Joerg Roedel <joerg.roedel@amd.com>

Thanks!
