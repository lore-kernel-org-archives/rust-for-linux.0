Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916478;
	b=lob3TEQOWoRwIA76P/u2+aw6oGVZfx3SWn+4+3WDS6igfQ42KPCVdC0wG+uqaGpLX9hK
	 3V/RZN/scXaKFubnYD+NR2gJ4/MpticQ2kU0OQkoOimbdaIW1ouC4qCBjtUDehJdIoXPA
	 +J3FTItTWfYxREZQetf9oZ6BlkNNZ/8QSpwbO1zZ6vPToOLdjdJtEGaeveQT2koET0Vkz
	 1nS+TInItuVmODnHGqynT0AO/ZnT9oCXK47UjbpjzT3AQj0oYsCyC/Z45xjqfnGk1NONb
	 p7tVboHgE3UXXDu1zlK06BJ27HMSCzCwYsWelg1BQRaY2tmN7mUsY7W69A3rideh7YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
	b=DXUnBj7sGNzOU0WSfaY7qzDg8v6kNMnaw5dizrGx6pUesLEXCVyuWXqXbua0XrKjyTOB
	 G/8PZ9/WplYq5hxCWZZAQrcn9Llv7STpTS8n4TDipt6uk0DUd427aUpOqOs0OtFpDBiwW
	 fj2cK2t3VxK+k4FTGEcAo3uN3DR2VTKfLwuR8kYSmWjF0pMobcwCwbNa4blhzQ5vppDqz
	 JE9hFdUEZAbk/CRdOGVuMqFNrWBDcsDSahHO/42O46dZZ5LKz8+tcz9sqrYC/ek0Tu3gc
	 6HtIp3GtwiqFhx9PJSf1wu2OeBiEYAFPTJP3LbEzrNDzBC/gckwadCLGFxpAL3oDQCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxD+7Kbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D60D606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 05:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D60D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxD+7Kbd
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so3981061fa.2
        for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 21:14:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916476; cv=none;
        d=google.com; s=arc-20260327;
        b=cJdWXSOL81jCfIkNNBeP4vvBx9ZSEJzJZ6m2Is3d5arx+at/ff2TVe0Y0aU1TT47Z3
         PMVxnsHW+2YLTyDZt/J39q9Zd8dcvQgIIM4x/QFITbbcov26W4Jx3uM188/DBDeSVon2
         FTjKIKfOCZ5WMJ5oCnUhoVctA+MWAJpBttb/joPBTOMEFh6PJRDjy7jCSOnM9avj/mWt
         EEgTjZK7lLm2bvnzRRm5JxbsQmCjLSDLdH+twV5YzO6TeK5+fsLO/15k9HGH6eTBGy3I
         V7nolgVnlHnIpXO5ybmrnuiyLeOzBIulVqHvGigZ6nuKPBD63VA3U1Bii05HTqpYi5if
         jxsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
        fh=LS5vY9M2wK7YSI1VDgqhgdkBhD1ekgosV+jSVh4/v0c=;
        b=bqCBbMzm+ADvLbkgbVdy6xV7TWLJoNmU6R2TOnfW7MVGQxgIj2BawS3O+9vOY4m7zi
         Qk/Csi5EACdnaNm//S7vre6uTIlhBiZLlxRjpxkECzkRVpo5boL02QJ0C9RfXpMoyMi2
         pwUGJVLLylhDYn9pu3ahFkEx6fm06GtSAuz1OWwuJjXYMhJU9EISgbks2M4wY945JnwF
         n/aPYQEB+SCAssFrRpr/s4WF3sgOzwgTh1K5kym0txdohzUsV1oSXg3gkUYXiy/wr2WP
         lI0uZza5zA+fKYlz0Ss+zEq3ph2YZurbvPhjvM0HsTbIhPVPy33i/7Y/Zr12EhrFt6Q8
         i8rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916476; x=1798521276; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
        b=VxD+7KbdgZ7pfh3D9j73mPuD7fdU2wf64fmNYYY8a+4oVKct5Dknc2Up7I3xRtVYhu
         cim2kYwNvzUHhWEjSWc3UBQ0sY+TtElOgMLNcv4olxbKHm6NZ8P44/q8o0g407sne6Ur
         YN0zLQUdoM8T/qZETzT/+9QU40J1mtDJWMtqBX4uVVacZHPYnOwpzZK9alvd+OhmxsT+
         KJj7X/vHmpDWamGOBrYyHA70vPNdXL7gyuvd+icHdnOeKRbdziGRjNq91ZcAWVj4Xtki
         Ectg/ZJ1LPkPGjkc3VeD5pIqFT1loX3DI44kuFUOFibm9xYq3+RJiJfZX+NJ6tScsmKF
         bUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916476; x=1798521276;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
        b=i5J1EyhMGFZqwN2fjDVKXuX4MEFUGR97d61Wh1zWwcLbndml+NDtMQ+NFSaaOrCA0b
         7atLhoKKC7+0Cb7Pqv3zlirIUcRluQTLeWKhy6ouyENWz6vF1bn0XGfEwrxTWkkTMXep
         IHSN93Bt5AQnfj2O8tnBSX4V/e40fCYfGmS4DrGe7eXjjOmj6KbFF+yrWAL2reNIbsLV
         Nec95Gmkgt2FoU45Re9aeZ1ISowQrKe5g3ebox2arXI1PsDcVAyZqUA+zD0ax/Fjiwv6
         ePufF3ciOVMxjJ+R6nGGfCIlSB8osfOdSqMnhDAQXbHM5VfrvevJuTyoDwqRXPGdC9y0
         KPBw==
X-Gm-Message-State: AB4q+uEyeVgN1gKmGJ9v4w2kQHN9zP0UzaKEuYNq8t2my/ff600e0yqe
	UsHMt1e/JcMhDIZqs41RMHzRMd0K3uNsdnPpvUYNOalFO/USUvDV38pipOisnRSCwwe1POFCFZy
	y9oIaGnS913DaS6C45Kw1hyeipOHC+gzz9/+4xV0=
X-Gm-Gg: AZFdTZd8yqk47ufB4TS5g4lWap5RJgOpB9EX+LAGUdPxAoEgwLQXSUYExWAxwh2z5MP
	d+24LflA0e6ewfQAjtYwRQvlzIZC90RJEU3gS4zrzjDnJKWV0uHD6fVlU8N4MqveuVqoNSzjFUr
	mODXRNJxU5Qh1of/kWZYH80A3ci63aQQX3fIKijkUktNdc48XNVn433Anjzhi4l4a3vwswHTkLG
	IHGdYmUGBWwg1bxVMKEXKyF2pnjtGEDEl8CIrVgvnba7Ijg5yMTZwz2tn3AMokUZx3IIPGUx3Dg
	jJCLpGniVJ+h1FUCxoRpncp+Ug3FpEYrY181ArNVlF4AEEBMze3QEm/tp1xyjtv7BrmZF/Q1tSh
	Jmw6cHLdcw30pylyY4uELTXdPfCyHJafcC7cjZxn0t9WhWyFpOPHvMx9MQZTi6nKGCjcpQtfmdP
	nofewNecp1YfgdsuY=
X-Received: by 2002:a05:651c:1607:b0:3b0:4264:988f with SMTP id
 38308e7fff4ca-3c253b5cccbmr2528721fa.7.1797916475482; Mon, 21 Dec 2026
 21:14:35 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 00:14:24 -0500
X-Gm-Features: Aa3M54rjkFhlbIlJjWzsukSzR00m9yLkoFqji2oOuJ9phyaiGjoFKGlnXwq5dGQ
Message-ID: <CAESH5odjV5FnxCxX8Qps7SmAoM3tSX2jXKPE9DYxA8UX4qDR3g@mail.gmail.com>
Subject: [BUG] rust: cpumask: CpumaskVar dereferencing can cause out-of-bounds
 accesses with CONFIG_CPUMASK_OFFSTACK
To: viresh.kumar@linaro.org, Miguel Ojeda <ojeda@kernel.org>, akpm@linux-foundation.org
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

With CONFIG_CPUMASK_OFFSTACK enabled, CpumaskVar can allocate
less memory than the size of Cpumask, while Deref/DerefMut return
references to a full-sized Cpumask.

On 7.1-rc4 (287afdc7671a), with CONFIG_CPUMASK_OFFSTACK=y
and CONFIG_NR_CPUS=8192, the following safe Rust sequence
triggers a KASAN slab-out-of-bounds read on x86-64 QEMU with
two CPUs:

    let mut a = CpumaskVar::new_zero(GFP_KERNEL)?;
    let mut b = CpumaskVar::new_zero(GFP_KERNEL)?;
    a.setall();
    core::mem::swap(&mut *a, &mut *b);

In this configuration, Cpumask is 1024 bytes, while the underlying
allocation is only 8 bytes. Depending on the allocation addresses,
the optional Rust UB check for overlapping memory ranges may
trigger instead.

I also checked the relevant implementations on 7.4
(c912c0c963de), where the issue remains present.

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
